<?php
require_once 'functions.php';
require_login();
$uid = (int)current_user()['id'];
$meals = [
    'cafe_manha' => ['label'=>'Café da manhã','category'=>'Café da manhã'],
    'almoco' => ['label'=>'Almoço','category'=>'Almoço'],
    'jantar' => ['label'=>'Jantar','category'=>'Jantar'],
];
$weekdayNames = [1=>'Segunda',2=>'Terça',3=>'Quarta',4=>'Quinta',5=>'Sexta',6=>'Sábado',7=>'Domingo'];
$startFrom = $_POST['week'] ?? $_GET['week'] ?? date('Y-m-d');
$weekDate = DateTimeImmutable::createFromFormat('!Y-m-d', $startFrom);
if (!$weekDate || $weekDate->format('Y-m-d') !== $startFrom) $weekDate = new DateTimeImmutable('today');
$weekStart = $weekDate->modify('monday this week')->format('Y-m-d');
$weekEnd = (new DateTimeImmutable($weekStart))->modify('+6 days')->format('Y-m-d');
$error = '';

function refresh_week_shopping(PDO $pdo, int $uid, string $weekStart): void {
    $ownTransaction = !$pdo->inTransaction();
    if ($ownTransaction) $pdo->beginTransaction();
    try {
        $q = $pdo->prepare('SELECT LOWER(TRIM(nome_ingrediente)) nome_key, LOWER(TRIM(unidade)) unit_key, comprado FROM lista_compras WHERE usuario_id=? AND semana_inicio=?');
        $q->execute([$uid, $weekStart]);
        $checked = [];
        foreach ($q->fetchAll() as $row) $checked[$row['nome_key'].'|'.$row['unit_key']] = (int)$row['comprado'];

        $q = $pdo->prepare("SELECT MIN(ir.nome_ingrediente) nome_ingrediente, MIN(ir.unidade) unidade, SUM(ir.quantidade) quantidade
            FROM planejamento_refeicoes p
            JOIN ingredientes_receitas ir ON ir.receita_id=p.receita_id
            WHERE p.usuario_id=? AND p.data_refeicao BETWEEN ? AND ?
              AND NOT EXISTS (
                SELECT 1 FROM alimentos a WHERE a.usuario_id=p.usuario_id
                  AND a.validade>=CURDATE()
                  AND LOWER(TRIM(a.nome))=LOWER(TRIM(ir.nome_ingrediente))
              )
            GROUP BY LOWER(TRIM(ir.nome_ingrediente)), LOWER(TRIM(ir.unidade))
            ORDER BY MIN(ir.nome_ingrediente)");
        $q->execute([$uid, $weekStart, (new DateTimeImmutable($weekStart))->modify('+6 days')->format('Y-m-d')]);
        $items = $q->fetchAll();

        $q = $pdo->prepare('DELETE FROM lista_compras WHERE usuario_id=? AND semana_inicio=?');
        $q->execute([$uid, $weekStart]);
        $insert = $pdo->prepare('INSERT INTO lista_compras(usuario_id,semana_inicio,nome_ingrediente,quantidade,unidade,comprado) VALUES(?,?,?,?,?,?)');
        foreach ($items as $item) {
            $key = mb_strtolower(trim($item['nome_ingrediente'])).'|'.mb_strtolower(trim($item['unidade']));
            $insert->execute([$uid, $weekStart, $item['nome_ingrediente'], $item['quantidade'], $item['unidade'], $checked[$key] ?? 0]);
        }
        if ($ownTransaction) $pdo->commit();
    } catch (Throwable $exception) {
        if ($ownTransaction && $pdo->inTransaction()) $pdo->rollBack();
        throw $exception;
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $action = $_POST['action'] ?? '';
    if ($action === 'save_day') {
        $mealDate = $_POST['data_refeicao'] ?? '';
        $date = DateTimeImmutable::createFromFormat('!Y-m-d', $mealDate);
        if (!$date || $date->format('Y-m-d') !== $mealDate || $mealDate < $weekStart || $mealDate > $weekEnd) {
            flash('A data selecionada não pertence a esta semana.', 'error');
            redirect('planejador.php?week='.rawurlencode($weekStart));
        }
        try {
            $pdo->beginTransaction();
            foreach ($meals as $period => $meal) {
                $recipeId = (int)($_POST['slots'][$period] ?? 0);
                $pdo->prepare('DELETE FROM planejamento_refeicoes WHERE usuario_id=? AND data_refeicao=? AND periodo=?')->execute([$uid, $mealDate, $period]);
                if ($recipeId > 0) {
                    $q = $pdo->prepare('SELECT id FROM receitas WHERE id=? AND categoria=?');
                    $q->execute([$recipeId, $meal['category']]);
                    if (!$q->fetchColumn()) throw new DomainException('Escolha uma receita da categoria correspondente à refeição.');
                    $pdo->prepare('INSERT INTO planejamento_refeicoes(usuario_id,receita_id,data_refeicao,periodo) VALUES(?,?,?,?)')->execute([$uid, $recipeId, $mealDate, $period]);
                }
            }
            refresh_week_shopping($pdo, $uid, $weekStart);
            $pdo->commit();
            flash('Plano do dia salvo. A lista de compras foi atualizada.');
            redirect('planejador.php?week='.rawurlencode($weekStart).'#lista-compras');
        } catch (DomainException $exception) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $error = $exception->getMessage();
        } catch (Throwable $exception) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $error = 'Não foi possível salvar o plano. Confira se aplicou a atualização do banco.';
        }
    } elseif ($action === 'toggle_item') {
        $itemId = (int)($_POST['item_id'] ?? 0);
        $checkedValue = isset($_POST['comprado']) ? 1 : 0;
        $q = $pdo->prepare('UPDATE lista_compras SET comprado=? WHERE id=? AND usuario_id=? AND semana_inicio=?');
        $q->execute([$checkedValue, $itemId, $uid, $weekStart]);
        redirect('planejador.php?week='.rawurlencode($weekStart).'#lista-compras');
    }
}

try {
    refresh_week_shopping($pdo, $uid, $weekStart);
} catch (PDOException $exception) {
    if ($exception->getCode() !== '42S02') throw $exception;
    nav_header('Planejador semanal');
    ?>
    <section class="panel migration-notice"><i class="fa-solid fa-database"></i><div><h1>Atualização do banco necessária</h1><p>Para ativar o planejador e a lista automática, importe <code>database/upgrade_planner.sql</code> pelo phpMyAdmin e recarregue esta página.</p></div></section>
    <?php
    nav_footer();
    exit;
}
$q = $pdo->prepare('SELECT id,nome,tempo_preparo,categoria FROM receitas ORDER BY nome');
$q->execute();
$recipesByCategory = [];
foreach ($q->fetchAll() as $recipe) $recipesByCategory[$recipe['categoria']][] = $recipe;
$q = $pdo->prepare('SELECT data_refeicao,periodo,receita_id FROM planejamento_refeicoes WHERE usuario_id=? AND data_refeicao BETWEEN ? AND ?');
$q->execute([$uid, $weekStart, $weekEnd]);
$plans = [];
foreach ($q->fetchAll() as $plan) $plans[$plan['data_refeicao']][$plan['periodo']] = (int)$plan['receita_id'];
$q = $pdo->prepare('SELECT * FROM lista_compras WHERE usuario_id=? AND semana_inicio=? ORDER BY comprado ASC,nome_ingrediente ASC');
$q->execute([$uid, $weekStart]);
$shoppingItems = $q->fetchAll();
$plannedCount = 0;
foreach ($plans as $slots) $plannedCount += count($slots);
$prevWeek = (new DateTimeImmutable($weekStart))->modify('-7 days')->format('Y-m-d');
$nextWeek = (new DateTimeImmutable($weekStart))->modify('+7 days')->format('Y-m-d');
$monthNames = [1=>'janeiro',2=>'fevereiro',3=>'março',4=>'abril',5=>'maio',6=>'junho',7=>'julho',8=>'agosto',9=>'setembro',10=>'outubro',11=>'novembro',12=>'dezembro'];
$startObj = new DateTimeImmutable($weekStart);
$endObj = new DateTimeImmutable($weekEnd);
$weekLabel = $startObj->format('d').' '.$monthNames[(int)$startObj->format('n')].' — '.$endObj->format('d').' '.$monthNames[(int)$endObj->format('n')];
nav_header('Planejador semanal');
?>
<div class="page-head planner-head"><div><span class="eyebrow">PLANEJAMENTO DA CASA</span><h1>Planejador semanal</h1><p>Escolha receitas para a semana. Os ingredientes que faltarem vão direto para sua lista de compras.</p></div></div>
<?php if ($error): ?><div class="alert error"><?=e($error)?></div><?php endif; ?>
<section class="planner-toolbar" id="week-plan"><a class="week-arrow" href="?week=<?=e($prevWeek)?>" aria-label="Semana anterior"><i class="fa-solid fa-chevron-left"></i></a><div><span class="eyebrow">SUA SEMANA</span><h2><?=e($weekLabel)?></h2><small><?=$plannedCount?> refeição(ões) planejada(s)</small></div><a class="week-arrow" href="?week=<?=e($nextWeek)?>" aria-label="Próxima semana"><i class="fa-solid fa-chevron-right"></i></a><a class="btn btn-outline btn-small week-current" href="planejador.php">Esta semana</a></section>
<section class="planner-grid">
<?php for ($dayOffset=0; $dayOffset<7; $dayOffset++): $day=(new DateTimeImmutable($weekStart))->modify('+'.$dayOffset.' days'); $dayKey=$day->format('Y-m-d'); $isToday=$dayKey===date('Y-m-d'); ?>
    <article class="planner-day <?=$isToday?'is-today':''?>"><div class="planner-day-title"><div><span class="eyebrow"><?=$isToday?'HOJE':strtoupper($weekdayNames[(int)$day->format('N')])?></span><h2><?=e($day->format('d/m'))?></h2></div><i class="fa-regular fa-calendar"></i></div><form method="post" class="planner-day-form"><?=form_csrf()?><input type="hidden" name="action" value="save_day"><input type="hidden" name="week" value="<?=e($weekStart)?>"><input type="hidden" name="data_refeicao" value="<?=e($dayKey)?>">
    <?php foreach ($meals as $period=>$meal): $selectedId=$plans[$dayKey][$period]??0; ?>
        <label class="meal-field"><span><?=e($meal['label'])?></span><select name="slots[<?=e($period)?>]"><option value="0">Escolher receita</option><?php foreach ($recipesByCategory[$meal['category']]??[] as $recipe): ?><option value="<?=$recipe['id']?>" <?=$selectedId===(int)$recipe['id']?'selected':''?>><?=e($recipe['nome'])?> · <?=$recipe['tempo_preparo']?> min</option><?php endforeach; ?></select></label>
    <?php endforeach; ?><button class="btn btn-small save-day"><i class="fa-solid fa-plus"></i> Adicionar ao plano e gerar compras</button></form></article>
<?php endfor; ?>
</section>
<section class="shopping-section" id="lista-compras"><div class="shopping-heading"><div><span class="eyebrow">AUTOMÁTICA PELO SEU PLANO</span><h2>Lista de compras</h2><p>Ingredientes ausentes da sua despensa, agrupados para esta semana.</p></div><div class="shopping-count"><strong><?=count($shoppingItems)?></strong><small>itens faltantes</small></div></div><div class="shopping-card">
<?php if (!$plannedCount): ?><div class="empty-state"><i class="fa-solid fa-calendar-plus"></i><p>Adicione receitas ao seu plano para montar a lista de compras.</p></div><?php elseif (!$shoppingItems): ?><div class="shopping-all-set"><i class="fa-solid fa-circle-check"></i><div><b>Você já tem tudo para as refeições planejadas.</b><p>Se mudar seu plano ou despensa, a lista será atualizada automaticamente.</p></div></div><?php else: ?><div class="shopping-list"><?php foreach ($shoppingItems as $item): ?><form method="post" class="shopping-row <?=$item['comprado']?'is-checked':''?>"><?=form_csrf()?><input type="hidden" name="action" value="toggle_item"><input type="hidden" name="week" value="<?=e($weekStart)?>"><input type="hidden" name="item_id" value="<?=$item['id']?>"><label><input type="checkbox" name="comprado" value="1" <?=$item['comprado']?'checked':''?> onchange="this.form.submit()"><span class="checkmark"><i class="fa-solid fa-check"></i></span><span class="shopping-name"><?=e($item['nome_ingrediente'])?></span></label><span class="shopping-quantity"><?=e(rtrim(rtrim(number_format((float)$item['quantidade'],2,'.',''),'0'),'.'))?> <?=e($item['unidade'])?></span></form><?php endforeach; ?></div><?php endif; ?>
</div></section>
<?php nav_footer(); ?>

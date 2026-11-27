<?php
require_once 'functions.php';
require_login();
$uid = current_user()['id'];
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $action = $_POST['action'] ?? '';
    $id = (int)($_POST['id'] ?? 0);
    if ($action === 'delete') {
        $q = $pdo->prepare('DELETE FROM alimentos WHERE id = ? AND usuario_id = ?');
        $q->execute([$id, $uid]);
        flash('Alimento excluído.');
        redirect('despensa.php');
    }
    $name = trim($_POST['nome'] ?? '');
    $category = $_POST['categoria'] ?? '';
    $quantity = (float)($_POST['quantidade'] ?? 0);
    $unit = trim($_POST['unidade'] ?? 'un');
    $date = $_POST['validade'] ?? '';
    $notes = trim($_POST['observacoes'] ?? '');
    $dateObject = DateTime::createFromFormat('Y-m-d', $date);
    if ($name === '' || mb_strlen($name) > 120 || !in_array($category, categories(), true) || $quantity <= 0 || $quantity > 999999 || !preg_match('/^[\p{L}]{1,20}$/u', $unit) || !$dateObject || $dateObject->format('Y-m-d') !== $date) {
        $error = 'Confira nome, categoria, quantidade, unidade e data de validade.';
    } else {
        if ($action === 'edit') {
            $q = $pdo->prepare('UPDATE alimentos SET nome=?,categoria=?,quantidade=?,unidade=?,validade=?,observacoes=? WHERE id=? AND usuario_id=?');
            $q->execute([$name, $category, $quantity, $unit, $date, $notes, $id, $uid]);
            flash('Alimento atualizado.');
        } else {
            $q = $pdo->prepare('INSERT INTO alimentos(usuario_id,nome,categoria,quantidade,unidade,validade,observacoes) VALUES(?,?,?,?,?,?,?)');
            $q->execute([$uid, $name, $category, $quantity, $unit, $date, $notes]);
            flash('Alimento adicionado.');
        }
        redirect('despensa.php');
    }
}

$term = trim($_GET['q'] ?? '');
$categoryFilter = $_GET['categoria'] ?? '';
$statusFilter = $_GET['situacao'] ?? '';
$sql = 'SELECT * FROM alimentos WHERE usuario_id = ? AND (? = \'\' OR nome LIKE ?) AND (? = \'\' OR categoria = ?)';
$params = [$uid, $term, '%'.$term.'%', $categoryFilter, $categoryFilter];
$statusConditions = [
    'vencido' => 'validade < CURDATE()',
    'hoje' => 'validade = CURDATE()',
    'ate3' => 'validade BETWEEN DATE_ADD(CURDATE(), INTERVAL 1 DAY) AND DATE_ADD(CURDATE(), INTERVAL 3 DAY)',
    'ate7' => 'validade BETWEEN DATE_ADD(CURDATE(), INTERVAL 4 DAY) AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)',
    'prazo' => 'validade > DATE_ADD(CURDATE(), INTERVAL 7 DAY)',
];
if (isset($statusConditions[$statusFilter])) $sql .= ' AND '.$statusConditions[$statusFilter];
$sql .= ' ORDER BY validade ASC';
$q = $pdo->prepare($sql);
$q->execute($params);
$foods = $q->fetchAll();
$edit = null;
if (isset($_GET['edit'])) {
    $q = $pdo->prepare('SELECT * FROM alimentos WHERE id = ? AND usuario_id = ?');
    $q->execute([(int)$_GET['edit'], $uid]);
    $edit = $q->fetch();
}
nav_header('Minha despensa');
?>
<div class="page-head"><div><span class="eyebrow">MINHA COZINHA</span><h1>Minha despensa</h1><p>Alimentos, quantidades e validades reunidos em um só lugar.</p></div><a class="btn" href="#form-alimento"><i class="fa-solid fa-plus"></i> Adicionar alimento</a></div>
<?php if ($error): ?><div class="alert error"><?=e($error)?></div><?php endif; ?>
<section class="pantry-overview"><div><i class="fa-solid fa-boxes-stacked"></i><span><b><?=count($foods)?></b><small>itens nesta visualização</small></span></div><p>Use os filtros para localizar um alimento ou conferir o que precisa de atenção pela validade.</p></section>
<section class="panel"><form class="filter-row" method="get"><input name="q" value="<?=e($term)?>" placeholder="Pesquisar alimento"><select name="categoria"><option value="">Todas as categorias</option><?php foreach (categories() as $category): ?><option <?= $categoryFilter === $category ? 'selected' : '' ?> value="<?=e($category)?>"><?=e($category)?></option><?php endforeach; ?></select><select name="situacao"><option value="">Todas as validades</option><option value="vencido" <?= $statusFilter === 'vencido' ? 'selected' : '' ?>>Vencidos</option><option value="hoje" <?= $statusFilter === 'hoje' ? 'selected' : '' ?>>Vencem hoje</option><option value="ate3" <?= $statusFilter === 'ate3' ? 'selected' : '' ?>>Até 3 dias</option><option value="ate7" <?= $statusFilter === 'ate7' ? 'selected' : '' ?>>Até 7 dias</option><option value="prazo" <?= $statusFilter === 'prazo' ? 'selected' : '' ?>>Dentro do prazo</option></select><button class="btn btn-small">Filtrar</button><a class="btn btn-outline btn-small" href="despensa.php">Limpar</a></form>
<div class="table-wrap"><table><thead><tr><th>Alimento</th><th>Categoria</th><th>Quantidade</th><th>Validade</th><th>Situação</th><th>Ações</th></tr></thead><tbody><?php foreach ($foods as $food): [$days, $status] = validity($food['validade']); ?><tr><td><b><?=e($food['nome'])?></b><?php if ($food['observacoes']): ?><small class="table-note"><?=e($food['observacoes'])?></small><?php endif; ?></td><td><?=e($food['categoria'])?></td><td><?=e($food['quantidade'])?> <?=e($food['unidade'])?></td><td><?=date('d/m/Y', strtotime($food['validade']))?></td><td><span class="badge <?=$days < 0 ? 'danger' : ($days <= 3 ? 'warning' : 'ok')?>"><?=e($status)?></span></td><td class="table-actions"><a class="text-link" href="despensa.php?edit=<?=$food['id']?>#form-alimento">Editar</a><form method="post" onsubmit="return confirm('Excluir este alimento?')"><?=form_csrf()?><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<?=$food['id']?>"><button class="icon-btn delete" aria-label="Excluir">×</button></form></td></tr><?php endforeach; ?></tbody></table><?php if (!$foods): ?><div class="empty-state">Nenhum alimento encontrado. Ajuste os filtros ou cadastre um alimento.</div><?php endif; ?></div></section>
<section class="panel form-panel" id="form-alimento"><span class="eyebrow"><?=$edit ? 'ATUALIZAR ITEM' : 'NOVO ITEM'?></span><h2><?=$edit ? 'Editar alimento' : 'Adicionar alimento'?></h2><form method="post"><?=form_csrf()?><input type="hidden" name="action" value="<?=$edit ? 'edit' : 'add'?>"><input type="hidden" name="id" value="<?=e($edit['id'] ?? '')?>"><div class="form-grid"><label>Nome<input name="nome" maxlength="120" required value="<?=e($edit['nome'] ?? '')?>"></label><label>Categoria<select name="categoria" required><?php foreach (categories() as $category): ?><option <?=($edit['categoria'] ?? '') === $category ? 'selected' : ''?> value="<?=e($category)?>"><?=e($category)?></option><?php endforeach; ?></select></label><label>Quantidade<input type="number" min="0.01" max="999999" step="0.01" name="quantidade" value="<?=e($edit['quantidade'] ?? '1')?>" required></label><label>Unidade<input name="unidade" maxlength="20" value="<?=e($edit['unidade'] ?? 'un')?>" required placeholder="kg, g, L, ml, un"></label><label>Data de validade<input type="date" name="validade" required value="<?=e($edit['validade'] ?? '')?>"></label><label>Observações<input name="observacoes" maxlength="500" value="<?=e($edit['observacoes'] ?? '')?>"></label></div><button class="btn"><?=$edit ? 'Salvar alterações' : 'Adicionar à despensa'?></button><?php if ($edit): ?> <a class="btn btn-outline" href="despensa.php">Cancelar</a><?php endif; ?></form></section>
<?php nav_footer(); ?>

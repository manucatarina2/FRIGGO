<?php
require_once 'functions.php';
require_login();
$uid = current_user()['id'];
$term = trim($_GET['q'] ?? '');
$category = $_GET['categoria'] ?? '';
$sql = "SELECT r.*, COUNT(ir.id) AS ingredientes,
        SUM(a.id IS NOT NULL) AS disponiveis, SUM(a.id IS NULL) AS faltantes,
        MIN(CASE WHEN a.validade >= CURDATE() THEN a.validade END) AS validade_proxima
        FROM receitas r
        JOIN ingredientes_receitas ir ON ir.receita_id = r.id
        LEFT JOIN alimentos a ON a.usuario_id = ? AND LOWER(a.nome) = LOWER(ir.nome_ingrediente)
        WHERE (? = '' OR r.nome LIKE ?) AND (? = '' OR r.categoria = ?)
        GROUP BY r.id
        ORDER BY SUM(a.id IS NOT NULL) DESC, MIN(CASE WHEN a.validade >= CURDATE() THEN a.validade END) IS NULL, MIN(CASE WHEN a.validade >= CURDATE() THEN a.validade END), r.nome";
$q = $pdo->prepare($sql);
$q->execute([$uid, $term, '%'.$term.'%', $category, $category]);
$recipes = $q->fetchAll();
$q = $pdo->prepare('SELECT DISTINCT LOWER(nome) FROM alimentos WHERE usuario_id = ?');
$q->execute([$uid]);
$pantry = array_fill_keys($q->fetchAll(PDO::FETCH_COLUMN), true);
$ingredients = [];
if ($recipes) {
    $ids = array_column($recipes, 'id');
    $marks = implode(',', array_fill(0, count($ids), '?'));
    $q = $pdo->prepare("SELECT * FROM ingredientes_receitas WHERE receita_id IN ($marks) ORDER BY receita_id, id");
    $q->execute($ids);
    foreach ($q->fetchAll() as $ingredient) $ingredients[$ingredient['receita_id']][] = $ingredient;
}
nav_header('Receitas');
?>
<div class="page-head"><div><span class="eyebrow">COZINHE COM O QUE TEM</span><h1>Receitas para inspirar</h1><p>Ordenadas pela quantidade de ingredientes disponíveis, priorizando alimentos que vencem antes.</p></div></div>
<section class="panel"><form class="filter-row" method="get"><input name="q" value="<?=e($term)?>" placeholder="Pesquisar receita"><select name="categoria"><option value="">Todas as categorias</option><?php foreach (recipe_categories() as $c): ?><option <?= $category === $c ? 'selected' : '' ?> value="<?=e($c)?>"><?=e($c)?></option><?php endforeach; ?></select><button class="btn btn-small">Filtrar</button><a class="btn btn-outline btn-small" href="receitas.php">Limpar</a></form></section>
<div class="recipe-grid recipe-grid-full">
<?php foreach ($recipes as $r): ?><article class="recipe-card"><div class="recipe-image"><?php if ($r['imagem']): ?><img src="<?=e($r['imagem'])?>" alt="<?=e($r['nome'])?>"><?php else: ?><i class="fa-solid fa-utensils"></i><?php endif; ?></div><div class="recipe-body"><span class="eyebrow"><?=e($r['categoria'])?> · <?=$r['tempo_preparo']?> min</span><h2><?=e($r['nome'])?></h2><p><?=e($r['descricao'])?></p><div class="ingredient-list"><b>Ingredientes</b><?php foreach ($ingredients[$r['id']] ?? [] as $i): $has = isset($pantry[mb_strtolower($i['nome_ingrediente'])]); ?><span class="ingredient <?=$has ? 'have' : 'missing'?>"><i class="fa-solid <?=$has ? 'fa-circle-check' : 'fa-circle-minus'?>"></i><?=e($i['nome_ingrediente'])?> <small><?=e($i['quantidade'])?> <?=e($i['unidade'])?></small></span><?php endforeach; ?></div><p class="availability"><b><?=$r['disponiveis']?></b> disponível(is) · <b><?=$r['faltantes']?></b> faltante(s)</p><details><summary>Ver modo de preparo</summary><p><?=nl2br(e($r['modo_preparo']))?></p></details></div></article><?php endforeach; ?>
</div><?php if (!$recipes): ?><div class="empty-state">Nenhuma receita encontrada.</div><?php endif; ?>
<?php nav_footer(); ?>

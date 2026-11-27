<?php
require_once __DIR__ . '/config.php';
function e($v): string { return htmlspecialchars((string)$v, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
function redirect(string $to): never { header('Location: '.$to); exit; }
function csrf_token(): string { return $_SESSION['csrf'] ??= bin2hex(random_bytes(32)); }
function csrf_check(): void { if (!isset($_POST['csrf']) || !hash_equals($_SESSION['csrf'] ?? '', (string)$_POST['csrf'])) { http_response_code(403); exit('Solicitação inválida. Atualize a página e tente novamente.'); } }
function flash(string $message, string $type='success'): void { $_SESSION['flash']=['message'=>$message,'type'=>$type]; }
function current_user(): ?array { return $_SESSION['user'] ?? null; }
function require_login(): void { if (!current_user()) redirect('login.php'); }
function require_admin(): void { require_login(); if (current_user()['tipo_usuario'] !== 'admin') { http_response_code(403); exit('Acesso restrito à administração.'); } }
function categories(): array { return ['Frutas','Verduras e legumes','Carnes','Laticínios','Bebidas','Grãos e cereais','Congelados','Outros']; }
function recipe_categories(): array { return ['Café da manhã','Almoço','Jantar','Lanches','Sobremesas']; }
function validity(string $date): array { $days=(int)floor((strtotime($date)-strtotime(date('Y-m-d')))/86400); return [$days, $days<0?'Vencido':($days===0?'Vence hoje':($days<=3?'Até 3 dias':($days<=7?'Até 7 dias':'Dentro do prazo')))]; }
function nav_header(string $title='FRIGGO'): void {
 $user=current_user(); $f=$_SESSION['flash']??null; unset($_SESSION['flash']);
 ?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title><?=e($title)?> · FRIGGO</title><link rel="preconnect" href="https://fonts.googleapis.com"><link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="assets/style.css?v=planner-1"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"></head><body>
 <header class="topbar"><a class="brand" href="index.php" aria-label="FRIGGO - página inicial"><img src="assets/friggo-mark.png" alt=""><span class="brand-wordmark">FRIGGO</span></a><button class="menu-toggle" aria-label="Abrir menu" onclick="document.querySelector('.nav').classList.toggle('show')"><i class="fa-solid fa-bars"></i></button><nav class="nav"><div class="nav-links"><a href="index.php">Início</a><?php if($user): ?><a href="geladeira.php">Visão geral</a><a href="despensa.php">Minha despensa</a><a href="receitas.php">Receitas</a><a href="planejador.php">Planejador semanal</a><?php if($user['tipo_usuario']==='admin'): ?><a href="admin.php">Administração</a><?php endif; ?><?php else: ?><a href="index.php#sobre">Sobre</a><?php endif; ?></div><div class="nav-actions"><?php if($user): ?><a class="profile-link" href="perfil.php" aria-label="Meu perfil" title="Meu perfil"><i class="fa-regular fa-user"></i></a><a class="nav-cta" href="logout.php">Sair</a><?php else: ?><a href="login.php">Entrar</a><a class="nav-cta" href="cadastro.php">Começar agora <i class="fa-solid fa-arrow-right"></i></a><?php endif; ?></div></nav></header><main class="main-wrap">
 <?php if($f): ?><div class="alert <?=e($f['type'])?> wrap-alert"><?=e($f['message'])?></div><?php endif; ?>
 <?php
}
function nav_footer(): void { ?>
 </main><footer class="footer"><div class="footer-inner"><div><b>FRIGGO</b><p>Organização inteligente para uma cozinha mais simples.</p></div><small>Casa Viva Eletrodomésticos · <?=date('Y')?></small></div></footer><script src="assets/app.js?v=auth-panel-1"></script></body></html><?php }
function form_csrf(): void { echo '<input type="hidden" name="csrf" value="'.e(csrf_token()).'">'; }
function auth_promo_panel(): void {
    $items = [
        ['despensa', 'DESPENSA', 'Tudo no seu lugar.', 'Cadastre alimentos, quantidades e categorias para saber o que já tem em casa.'],
        ['validade', 'VALIDADES', 'Frescor no radar.', 'Acompanhe o que vence hoje e encontre rapidamente os itens que merecem atenção.'],
        ['receitas', 'RECEITAS', 'Inspiração à mesa.', 'Descubra receitas comparadas com os ingredientes disponíveis na sua despensa.'],
    ];
    ?>
    <aside class="auth-aside">
        <div class="auth-brand"><img src="assets/friggo-mark.png" alt=""><strong>FRIGGO</strong></div>
        <div class="auth-visual"><img src="assets/cozinha-friggo.png" alt="Cozinha com geladeira inteligente"><span class="auth-photo-tag"><i class="fa-solid fa-snowflake"></i> CASA VIVA · FRIGGO</span></div>
        <div class="auth-info" aria-live="polite">
            <span class="eyebrow" data-auth-kicker><?=e($items[0][1])?></span>
            <h2 data-auth-title><?=e($items[0][2])?></h2>
            <p data-auth-copy><?=e($items[0][3])?></p>
        </div>
        <div class="auth-tabs" role="group" aria-label="Conheça as funcionalidades do FRIGGO">
            <?php foreach ($items as $index => [$key, $kicker, $title, $copy]): ?>
                <button type="button" class="auth-tab <?=$index === 0 ? 'active' : ''?>" data-auth-tab data-kicker="<?=e($kicker)?>" data-title="<?=e($title)?>" data-copy="<?=e($copy)?>" aria-pressed="<?=$index === 0 ? 'true' : 'false'?>"><?=e(ucfirst($key))?></button>
            <?php endforeach; ?>
        </div>
    </aside>
    <?php
}

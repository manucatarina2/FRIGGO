<?php
require_once 'functions.php';
if (current_user()) redirect(current_user()['tipo_usuario'] === 'admin' ? 'admin.php' : 'geladeira.php');
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $email = strtolower(trim($_POST['email'] ?? ''));
    $q = $pdo->prepare('SELECT * FROM usuarios WHERE email = ?');
    $q->execute([$email]);
    $user = $q->fetch();
    if ($user && password_verify($_POST['senha'] ?? '', $user['senha'])) {
        session_regenerate_id(true);
        $_SESSION['user'] = ['id'=>(int)$user['id'],'nome'=>$user['nome'],'email'=>$user['email'],'tipo_usuario'=>$user['tipo_usuario'],'quantidade_pessoas'=>(int)$user['quantidade_pessoas']];
        redirect($user['tipo_usuario'] === 'admin' ? 'admin.php' : 'geladeira.php');
    }
    $error = 'E-mail ou senha inválidos.';
}
nav_header('Entrar');
?>
<section class="auth-layout">
    <?php auth_promo_panel(); ?>
    <div class="form-card"><span class="eyebrow">BEM-VINDA(O) DE VOLTA</span><h1>Acesse sua conta</h1><p class="muted">Entre para acompanhar sua despensa.</p>
        <?php if ($error): ?><div class="alert error"><?=e($error)?></div><?php endif; ?>
        <form method="post"><?=form_csrf()?>
            <label>E-mail<input type="email" name="email" autocomplete="email" required value="<?=e($_POST['email'] ?? '')?>"></label>
            <label>Senha<span class="password-wrap"><input id="senha" type="password" name="senha" autocomplete="current-password" required><button class="reveal" type="button" data-toggle-password="senha" aria-label="Mostrar senha"><i class="fa-regular fa-eye"></i></button></span></label>
            <button class="btn btn-full">Entrar</button>
        </form>
        <p class="form-bottom"><a href="redefinir.php">Esqueci minha senha</a></p>
        <p class="form-bottom">Ainda não tem uma conta? <a href="cadastro.php">Cadastre-se</a></p>
    </div>
</section>
<?php nav_footer(); ?>

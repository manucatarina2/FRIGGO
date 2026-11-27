<?php
require_once 'functions.php';
if (current_user()) redirect('geladeira.php');
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $name = trim($_POST['nome'] ?? '');
    $email = strtolower(trim($_POST['email'] ?? ''));
    $password = $_POST['senha'] ?? '';
    $confirm = $_POST['confirmar'] ?? '';
    $people = (int)($_POST['quantidade_pessoas'] ?? 0);
    if (mb_strlen($name) < 3 || !filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($password) < 8 || $password !== $confirm || $people < 1 || $people > 20) {
        $error = 'Confira os campos. A senha deve ter ao menos 8 caracteres e coincidir com a confirmação.';
    } else {
        try {
            $q = $pdo->prepare("INSERT INTO usuarios (nome,email,senha,quantidade_pessoas,tipo_usuario) VALUES (?,?,?,?, 'user')");
            $q->execute([$name, $email, password_hash($password, PASSWORD_DEFAULT), $people]);
            flash('Conta criada com sucesso. Você já pode entrar.');
            redirect('login.php');
        } catch (PDOException $exception) {
            $error = 'Este e-mail já está cadastrado.';
        }
    }
}
nav_header('Criar conta');
?>
<section class="auth-layout">
    <?php auth_promo_panel(); ?>
    <div class="form-card"><span class="eyebrow">CRIE SUA CONTA</span><h1>Vamos começar.</h1><p class="muted">Seus dados ajudam a personalizar sua experiência.</p>
        <?php if ($error): ?><div class="alert error"><?=e($error)?></div><?php endif; ?>
        <form method="post"><?=form_csrf()?>
            <label>Nome completo<input name="nome" maxlength="120" autocomplete="name" required value="<?=e($_POST['nome'] ?? '')?>"></label>
            <label>E-mail<input type="email" name="email" autocomplete="email" required value="<?=e($_POST['email'] ?? '')?>"></label>
            <label>Pessoas na residência<input type="number" name="quantidade_pessoas" min="1" max="20" value="<?=e($_POST['quantidade_pessoas'] ?? '1')?>" required></label>
            <label>Senha<input type="password" name="senha" minlength="8" autocomplete="new-password" required></label>
            <label>Confirmar senha<input type="password" name="confirmar" minlength="8" autocomplete="new-password" required></label>
            <button class="btn btn-full">Criar conta</button>
        </form>
        <p class="form-bottom">Já tem uma conta? <a href="login.php">Entrar</a></p>
    </div>
</section>
<?php nav_footer(); ?>

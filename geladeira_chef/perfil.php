<?php
require_once 'functions.php';
require_login();
$uid = current_user()['id'];
$q = $pdo->prepare('SELECT * FROM usuarios WHERE id = ?');
$q->execute([$uid]);
$user = $q->fetch();
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf_check();
    $name = trim($_POST['nome'] ?? '');
    $email = strtolower(trim($_POST['email'] ?? ''));
    $people = (int)($_POST['quantidade_pessoas'] ?? 0);
    $newPass = $_POST['nova_senha'] ?? '';
    if (mb_strlen($name) < 3 || !filter_var($email, FILTER_VALIDATE_EMAIL) || $people < 1 || $people > 20) {
        $error = 'Confira nome, e-mail e quantidade de pessoas.';
    } elseif ($newPass !== '' && (!password_verify($_POST['senha_atual'] ?? '', $user['senha']) || strlen($newPass) < 8 || $newPass !== ($_POST['confirmar_senha'] ?? ''))) {
        $error = !password_verify($_POST['senha_atual'] ?? '', $user['senha']) ? 'A senha atual não confere.' : 'A nova senha deve ter 8 caracteres e coincidir com a confirmação.';
    } else {
        try {
            $pdo->beginTransaction();
            $pdo->prepare('UPDATE usuarios SET nome = ?, email = ?, quantidade_pessoas = ? WHERE id = ?')->execute([$name, $email, $people, $uid]);
            if ($newPass !== '') $pdo->prepare('UPDATE usuarios SET senha = ? WHERE id = ?')->execute([password_hash($newPass, PASSWORD_DEFAULT), $uid]);
            $pdo->commit();
            $_SESSION['user']['nome'] = $name;
            $_SESSION['user']['email'] = $email;
            $_SESSION['user']['quantidade_pessoas'] = $people;
            flash('Perfil atualizado.');
            redirect('perfil.php');
        } catch (PDOException $ex) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $error = 'Este e-mail já está em uso.';
        }
    }
}
nav_header('Meu perfil');
?>
<div class="page-head"><div><span class="eyebrow">SUA CONTA</span><h1>Meu perfil</h1><p>Atualize suas informações e preferências.</p></div></div><section class="panel form-panel"><span class="eyebrow">DADOS PESSOAIS</span><?php if ($error): ?><div class="alert error"><?=e($error)?></div><?php endif; ?><form method="post"><?=form_csrf()?><div class="form-grid"><label>Nome<input name="nome" required value="<?=e($_POST['nome']??$user['nome'])?>"></label><label>E-mail<input type="email" name="email" required value="<?=e($_POST['email']??$user['email'])?>"></label><label>Pessoas na residência<input type="number" min="1" max="20" name="quantidade_pessoas" value="<?=e($_POST['quantidade_pessoas']??$user['quantidade_pessoas'])?>"></label></div><h2>Alterar senha</h2><p class="muted">Deixe os campos de senha vazios se não quiser alterar.</p><div class="form-grid"><label>Senha atual<input type="password" name="senha_atual" autocomplete="current-password"></label><label>Nova senha<input type="password" name="nova_senha" minlength="8" autocomplete="new-password"></label><label>Confirmar nova senha<input type="password" name="confirmar_senha" minlength="8" autocomplete="new-password"></label></div><button class="btn">Salvar alterações</button></form><p class="muted profile-meta">Conta criada em <?=date('d/m/Y',strtotime($user['data_cadastro']))?> · <?=e($user['tipo_usuario']==='admin'?'Administrador':'Usuário')?></p></section><?php nav_footer(); ?>

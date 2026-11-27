# FRIGGO — Casa Viva Eletrodomésticos

Aplicação PHP e MySQL para organizar alimentos, acompanhar validades e encontrar receitas a partir dos ingredientes disponíveis. A logo oficial recebida está em `assets/friggo-mark.png` e é usada sem alterações.

## Tecnologias

PHP 8+, MySQL/MariaDB, PDO, HTML, CSS, JavaScript, Font Awesome e Google Fonts.

## Instalação no XAMPP

1. Copie a pasta `geladeira_chef` para `C:\xampp\htdocs\FRIGGO` (ou mantenha seu nome atual).
2. Inicie Apache e MySQL no XAMPP.
3. No phpMyAdmin, importe `database/friggo.sql`. O script cria o banco `friggo` e as tabelas.
4. Confira o acesso local em `config.php` (padrão XAMPP: host `127.0.0.1`, usuário `root`, senha vazia). Também é possível configurar `FRIGGO_DB_HOST`, `FRIGGO_DB_NAME`, `FRIGGO_DB_USER` e `FRIGGO_DB_PASS` no ambiente.
5. Execute uma vez pelo navegador `http://localhost/FRIGGO/database/seed.php` ou pela linha de comando `php database/seed.php`.
6. Abra `http://localhost/FRIGGO/`. Se manteve a pasta `geladeira_chef`, use `http://localhost/geladeira/geladeira_chef/`.

## Dados de demonstração

- Administrador: `admin@friggo.local` / `FriggoAdmin26!`
- Usuários: `ana@friggo.local`, `bruno@friggo.local` ou `carla@friggo.local` / `FriggoDemo26!`

Contas e senhas são somente para demonstração local. Altere ou remova essas credenciais antes de qualquer implantação real. O seed pode ser executado novamente; ele não duplica usuários ou receitas, e renova os alimentos dos usuários de demonstração.

## Funcionalidades

- Cadastro, login com senha protegida, logout e autorização por papel.
- Recuperação de senha por token com expiração de 30 minutos. No ambiente local, o token é mostrado na própria tela após a solicitação.
- Dashboard com consultas reais, resumo de validade e categorias.
- CRUD de alimentos com separação por usuário, pesquisa, filtro e ordenação por validade.
- Receitas compartilhadas com comparação de ingredientes e priorização pela validade dos alimentos disponíveis.
- Painel administrativo com indicadores, consulta de usuários e CRUD de receitas. Upload aceita JPG, PNG ou WEBP até 3 MB.
- Perfil com atualização de dados e troca de senha solicitando a senha atual.
- Proteção CSRF, consultas PDO preparadas e saída escapada.

## Estrutura

`config.php` conexão e sessão; `functions.php` helpers, segurança e layout; páginas PHP organizadas por funcionalidade; `database/friggo.sql` esquema; `database/seed.php` dados demonstrativos; `assets/` identidade visual, CSS e JavaScript; `uploads/` imagens de receitas administradas.

## Observações

O host precisa ter a extensão PDO MySQL habilitada e permissão de escrita na pasta `uploads` para armazenar imagens enviadas pelo administrador. O token de recuperação local só é apresentado na sessão de desenvolvimento; em produção, substitua esse mecanismo por envio de e-mail e configure HTTPS.

## Planejador semanal

Em uma instalacao nova, as tabelas do planejador ja sao criadas por `database/friggo.sql`. Se o banco `friggo` ja existia, importe `database/upgrade_planner.sql` no phpMyAdmin antes de abrir o planejador. A lista de compras considera os ingredientes planejados que ainda nao estao cadastrados na despensa e preserva os itens marcados como comprados enquanto os planos da semana forem atualizados.
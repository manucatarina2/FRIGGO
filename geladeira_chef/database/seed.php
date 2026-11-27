<?php
require_once __DIR__ . '/../config.php';
$pdo->beginTransaction();
$people=[['Ana Souza','ana@friggo.local','user',3],['Bruno Lima','bruno@friggo.local','user',2],['Carla Mendes','carla@friggo.local','user',4],['Admin FRIGGO','admin@friggo.local','admin',1]];
$ids=[];
foreach($people as [$name,$email,$role,$house]){
 $q=$pdo->prepare('SELECT id FROM usuarios WHERE email=?');$q->execute([$email]);$id=$q->fetchColumn();
 if(!$id){$q=$pdo->prepare('INSERT INTO usuarios(nome,email,senha,quantidade_pessoas,tipo_usuario) VALUES(?,?,?,?,?)');$q->execute([$name,$email,password_hash($role==='admin'?'FriggoAdmin26!':'FriggoDemo26!',PASSWORD_DEFAULT),$house,$role]);$id=(int)$pdo->lastInsertId();}
 $ids[$email]=(int)$id;
}
$pdo->prepare('DELETE FROM alimentos WHERE usuario_id IN (?,?,?)')->execute([$ids['ana@friggo.local'],$ids['bruno@friggo.local'],$ids['carla@friggo.local']]);
$food=[['Maçã','Frutas',6,'un',-2],['Banana','Frutas',8,'un',0],['Tomate','Verduras e legumes',500,'g',2],['Cenoura','Verduras e legumes',4,'un',5],['Frango','Carnes',700,'g',2],['Leite','Laticínios',1,'L',0],['Queijo','Laticínios',250,'g',5],['Ovos','Outros',12,'un',10],['Arroz','Grãos e cereais',1,'kg',90],['Feijão','Grãos e cereais',500,'g',90],['Suco','Bebidas',1,'L',7],['Ervilha congelada','Congelados',300,'g',10],['Batata','Verduras e legumes',1,'kg',5],['Iogurte','Laticínios',2,'un',-1],['Pão','Outros',1,'un',0],['Macarrão','Grãos e cereais',500,'g',120],['Carne moída','Carnes',400,'g',-3],['Morango','Frutas',250,'g',2],['Manteiga','Laticínios',200,'g',10],['Peixe congelado','Congelados',500,'g',20],['Uva','Frutas',300,'g',5],['Alface','Verduras e legumes',1,'un',2],['Água','Bebidas',2,'L',60],['Milho','Congelados',1,'un',7],['Farinha','Grãos e cereais',1,'kg',120],['Abobrinha','Verduras e legumes',2,'un',5],['Presunto','Carnes',150,'g',0],['Laranja','Frutas',5,'un',10],['Creme de leite','Laticínios',1,'un',-2],['Pizza congelada','Congelados',1,'un',40]];
$ins=$pdo->prepare('INSERT INTO alimentos(usuario_id,nome,categoria,quantidade,unidade,validade,observacoes) VALUES(?,?,?,?,?,?,?)');
foreach($food as $i=>$f){$user=['ana@friggo.local','bruno@friggo.local','carla@friggo.local'][$i%3];$ins->execute([$ids[$user],$f[0],$f[1],$f[2],$f[3],date('Y-m-d',strtotime(($f[4]>=0?'+':'').$f[4].' days')), '']);}
$recipes=[
['Panqueca de banana','Café da manhã',15,'Panqueca macia e rápida para começar o dia.','Amasse a banana, misture ovo e farinha. Doure pequenas porções em frigideira untada.',['banana','ovo','farinha']],
['Omelete de queijo e tomate','Café da manhã',15,'Omelete simples com queijo derretido e tomate.','Bata os ovos, junte tomate e queijo. Cozinhe em frigideira até firmar.',['ovo','queijo','tomate']],
['Mingau de aveia','Café da manhã',10,'Uma opção cremosa e reconfortante.','Aqueça leite e aveia mexendo até engrossar. Finalize com banana.',['leite','banana']],
['Arroz e feijão caseiros','Almoço',40,'Combinação clássica para uma refeição completa.','Cozinhe o arroz. Refogue temperos, junte feijão cozido e sirva.',['arroz','feijão','tomate']],
['Frango com legumes','Almoço',35,'Frango dourado servido com legumes da estação.','Doure o frango em cubos. Acrescente cenoura e abobrinha, tempere e cozinhe até macio.',['frango','cenoura','abobrinha']],
['Macarrão ao tomate','Almoço',25,'Massa envolvida em molho fresco de tomate.','Cozinhe o macarrão. Refogue tomate picado, misture à massa e finalize com queijo.',['macarrão','tomate','queijo']],
['Escondidinho de carne','Almoço',50,'Purê de batata com recheio saboroso de carne.','Cozinhe e amasse batatas. Refogue a carne, monte em camadas e leve ao forno para dourar.',['batata','carne moída','queijo']],
['Sopa de legumes','Jantar',35,'Sopa leve que aproveita vegetais disponíveis.','Cozinhe batata, cenoura e abobrinha em água temperada. Amasse parte dos legumes para engrossar.',['batata','cenoura','abobrinha']],
['Frango cremoso','Jantar',30,'Frango ao molho cremoso para acompanhar arroz.','Doure o frango, junte creme de leite e tempere. Aqueça sem ferver e sirva.',['frango','creme de leite','arroz']],
['Salada colorida','Jantar',15,'Salada fresca com folhas, tomate e cenoura.','Lave e corte os vegetais. Misture e tempere a gosto antes de servir.',['alface','tomate','cenoura']],
['Sanduíche de queijo e tomate','Lanches',10,'Lanche rápido, quente e saboroso.','Recheie o pão com queijo e tomate. Aqueça em frigideira ou sanduicheira.',['pão','queijo','tomate']],
['Vitamina de banana','Lanches',5,'Bebida cremosa feita na hora.','Bata leite e banana no liquidificador e sirva gelado.',['leite','banana']],
['Bolo simples','Lanches',45,'Bolo caseiro para compartilhar.','Misture ovos, leite e farinha. Coloque em forma untada e asse a 180 graus até dourar.',['ovo','leite','farinha']],
['Maçã assada','Sobremesas',25,'Sobremesa simples com fruta assada.','Corte as maçãs, polvilhe canela se desejar e asse até ficarem macias.',['maçã']],
['Creme de morango','Sobremesas',10,'Creme gelado de fruta com laticínios.','Bata morangos com creme de leite, leve à geladeira por pelo menos uma hora.',['morango','creme de leite']]
];
foreach($recipes as $r){$q=$pdo->prepare('SELECT id FROM receitas WHERE nome=?');$q->execute([$r[0]]);$rid=$q->fetchColumn();if(!$rid){$q=$pdo->prepare('INSERT INTO receitas(nome,categoria,tempo_preparo,descricao,modo_preparo,imagem) VALUES(?,?,?,?,?,?)');$q->execute([$r[0],$r[1],$r[2],$r[3],$r[4],null]);$rid=(int)$pdo->lastInsertId();}else{$pdo->prepare('DELETE FROM ingredientes_receitas WHERE receita_id=?')->execute([$rid]);}
 foreach($r[5] as $ingredient){$q=$pdo->prepare('INSERT INTO ingredientes_receitas(receita_id,nome_ingrediente,quantidade,unidade) VALUES(?,?,1,?)');$q->execute([$rid,$ingredient,'un']);}}
$pdo->commit();
echo 'Seed FRIGGO concluído. Admin: admin@friggo.local / FriggoAdmin26! Usuários demo: ana@friggo.local, bruno@friggo.local, carla@friggo.local / FriggoDemo26!';

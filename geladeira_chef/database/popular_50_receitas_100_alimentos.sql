-- FRIGGO: 50 receitas completas (250 ingredientes relacionados) e 100 alimentos de demonstração.
-- Pré-requisitos: importar database/friggo.sql e executar database/seed.php.
-- Os alimentos são adicionados à conta ana@friggo.local. Datas relativas à execução.
USE friggo;
START TRANSACTION;
SET @friggo_demo_user := (SELECT id FROM usuarios WHERE email='ana@friggo.local' LIMIT 1);

-- Substitui somente estas 50 receitas e seus ingredientes, permitindo reexecutar a carga.
DELETE FROM receitas WHERE nome IN ('Panqueca de banana','Omelete de queijo e tomate','Mingau de aveia com maçã','Tapioca de queijo','Vitamina de mamão','Cuscuz com ovos','Iogurte com frutas e granola','Pão de queijo de frigideira','Crepioca de espinafre','Aveia dormida com manga','Arroz, feijão e frango grelhado','Macarrão ao molho de tomate','Escondidinho de carne moída','Risoto de abóbora','Peixe assado com legumes','Lentilha com legumes','Panqueca de carne','Salada de grão-de-bico','Carne de panela com mandioca','Berinjela recheada','Sopa cremosa de legumes','Frango cremoso com milho','Omelete de forno com legumes','Abobrinha gratinada','Caldo de mandioca com carne','Quiche de espinafre','Peixe ao leite de coco','Abóbora assada com grão-de-bico','Torta rápida de legumes','Macarrão de panela com frango','Sanduíche natural de frango','Pão de queijo caseiro','Bolinho de arroz','Patê de atum','Wrap de legumes','Pastel assado de queijo','Salada de frutas','Creme de abacate','Bolo de cenoura','Cookies de aveia e banana','Mousse de maracujá','Pudim de leite','Maçã assada com canela','Brigadeiro de panela','Banana caramelizada','Arroz-doce cremoso','Torta de limão','Gelatina com frutas','Cocada de forno','Creme de manga');
INSERT INTO receitas (nome,descricao,imagem,modo_preparo,tempo_preparo,categoria) VALUES
('Panqueca de banana','Panqueca de banana: preparo caseiro com banana, ovos, leite e ingredientes frescos.','assets/recipe-default.svg','Misture banana, ovos, leite, farinha de trigo, canela em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',15,'Café da manhã'),
('Omelete de queijo e tomate','Omelete de queijo e tomate: preparo caseiro com ovos, queijo muçarela, tomate e ingredientes frescos.','assets/recipe-default.svg','Misture ovos, queijo muçarela, tomate, cebola, azeite em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',12,'Café da manhã'),
('Mingau de aveia com maçã','Mingau de aveia com maçã: preparo caseiro com leite, aveia em flocos, maçã e ingredientes frescos.','assets/recipe-default.svg','Misture leite, aveia em flocos, maçã, canela, mel em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',10,'Café da manhã'),
('Tapioca de queijo','Tapioca de queijo: preparo caseiro com goma de tapioca, queijo muçarela, tomate e ingredientes frescos.','assets/recipe-default.svg','Misture goma de tapioca, queijo muçarela, tomate, orégano, manteiga em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',10,'Café da manhã'),
('Vitamina de mamão','Vitamina de mamão: preparo caseiro com mamão, leite, aveia em flocos e ingredientes frescos.','assets/recipe-default.svg','Misture mamão, leite, aveia em flocos, banana, mel em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',5,'Café da manhã'),
('Cuscuz com ovos','Cuscuz com ovos: preparo caseiro com flocão de milho, ovos, manteiga e ingredientes frescos.','assets/recipe-default.svg','Misture flocão de milho, ovos, manteiga, leite, cebolinha em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',20,'Café da manhã'),
('Iogurte com frutas e granola','Iogurte com frutas e granola: preparo caseiro com iogurte natural, morango, banana e ingredientes frescos.','assets/recipe-default.svg','Misture iogurte natural, morango, banana, granola, mel em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',5,'Café da manhã'),
('Pão de queijo de frigideira','Pão de queijo de frigideira: preparo caseiro com ovos, goma de tapioca, queijo parmesão e ingredientes frescos.','assets/recipe-default.svg','Misture ovos, goma de tapioca, queijo parmesão, requeijão, sal em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',12,'Café da manhã'),
('Crepioca de espinafre','Crepioca de espinafre: preparo caseiro com ovos, goma de tapioca, espinafre e ingredientes frescos.','assets/recipe-default.svg','Misture ovos, goma de tapioca, espinafre, queijo minas, sal em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',15,'Café da manhã'),
('Aveia dormida com manga','Aveia dormida com manga: preparo caseiro com aveia em flocos, leite, manga e ingredientes frescos.','assets/recipe-default.svg','Misture aveia em flocos, leite, manga, chia, iogurte natural em uma tigela. Prepare em frigideira, panela ou liquidificador, conforme a textura desejada. Cozinhe até aquecer e firmar quando necessário; sirva em seguida.',5,'Café da manhã'),
('Arroz, feijão e frango grelhado','Arroz, feijão e frango grelhado: preparo caseiro com arroz, feijão, peito de frango e ingredientes frescos.','assets/recipe-default.svg','Prepare arroz, feijão, peito de frango, alface, tomate. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',40,'Almoço'),
('Macarrão ao molho de tomate','Macarrão ao molho de tomate: preparo caseiro com macarrão, tomate, alho e ingredientes frescos.','assets/recipe-default.svg','Prepare macarrão, tomate, alho, cebola, manjericão. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',25,'Almoço'),
('Escondidinho de carne moída','Escondidinho de carne moída: preparo caseiro com batata, carne moída, leite e ingredientes frescos.','assets/recipe-default.svg','Prepare batata, carne moída, leite, queijo muçarela, tomate. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',55,'Almoço'),
('Risoto de abóbora','Risoto de abóbora: preparo caseiro com arroz arbóreo, abóbora, cebola e ingredientes frescos.','assets/recipe-default.svg','Prepare arroz arbóreo, abóbora, cebola, queijo parmesão, manteiga. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',40,'Almoço'),
('Peixe assado com legumes','Peixe assado com legumes: preparo caseiro com filé de peixe, batata, cenoura e ingredientes frescos.','assets/recipe-default.svg','Prepare filé de peixe, batata, cenoura, limão, azeite. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',45,'Almoço'),
('Lentilha com legumes','Lentilha com legumes: preparo caseiro com lentilha, cenoura, cebola e ingredientes frescos.','assets/recipe-default.svg','Prepare lentilha, cenoura, cebola, alho, salsinha. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',40,'Almoço'),
('Panqueca de carne','Panqueca de carne: preparo caseiro com leite, ovos, farinha de trigo e ingredientes frescos.','assets/recipe-default.svg','Prepare leite, ovos, farinha de trigo, carne moída, molho de tomate. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',45,'Almoço'),
('Salada de grão-de-bico','Salada de grão-de-bico: preparo caseiro com grão-de-bico, pepino, tomate e ingredientes frescos.','assets/recipe-default.svg','Prepare grão-de-bico, pepino, tomate, limão, salsinha. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',20,'Almoço'),
('Carne de panela com mandioca','Carne de panela com mandioca: preparo caseiro com acém bovino, mandioca, tomate e ingredientes frescos.','assets/recipe-default.svg','Prepare acém bovino, mandioca, tomate, cebola, alho. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',70,'Almoço'),
('Berinjela recheada','Berinjela recheada: preparo caseiro com berinjela, tomate, cebola e ingredientes frescos.','assets/recipe-default.svg','Prepare berinjela, tomate, cebola, queijo muçarela, azeite. Refogue os ingredientes aromáticos, junte os principais e cozinhe até ficarem macios e completamente preparados. Ajuste o tempero e sirva ainda quente.',45,'Almoço'),
('Sopa cremosa de legumes','Sopa cremosa de legumes: preparo caseiro com batata, cenoura, abobrinha e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte batata, cenoura, abobrinha, cebola, salsinha. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',35,'Jantar'),
('Frango cremoso com milho','Frango cremoso com milho: preparo caseiro com peito de frango, milho verde, creme de leite e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte peito de frango, milho verde, creme de leite, cebola, alho. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',30,'Jantar'),
('Omelete de forno com legumes','Omelete de forno com legumes: preparo caseiro com ovos, cenoura, tomate e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte ovos, cenoura, tomate, queijo minas, leite. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',30,'Jantar'),
('Abobrinha gratinada','Abobrinha gratinada: preparo caseiro com abobrinha, creme de leite, queijo muçarela e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte abobrinha, creme de leite, queijo muçarela, alho, orégano. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',35,'Jantar'),
('Caldo de mandioca com carne','Caldo de mandioca com carne: preparo caseiro com mandioca, acém bovino, cebola e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte mandioca, acém bovino, cebola, alho, cebolinha. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',50,'Jantar'),
('Quiche de espinafre','Quiche de espinafre: preparo caseiro com massa para torta, espinafre, ovos e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte massa para torta, espinafre, ovos, creme de leite, queijo parmesão. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',55,'Jantar'),
('Peixe ao leite de coco','Peixe ao leite de coco: preparo caseiro com filé de peixe, leite de coco, tomate e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte filé de peixe, leite de coco, tomate, cebola, coentro. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',35,'Jantar'),
('Abóbora assada com grão-de-bico','Abóbora assada com grão-de-bico: preparo caseiro com abóbora, grão-de-bico, azeite e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte abóbora, grão-de-bico, azeite, alho, salsinha. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',40,'Jantar'),
('Torta rápida de legumes','Torta rápida de legumes: preparo caseiro com leite, ovos, farinha de trigo e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte leite, ovos, farinha de trigo, cenoura, ervilha. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',45,'Jantar'),
('Macarrão de panela com frango','Macarrão de panela com frango: preparo caseiro com macarrão, peito de frango, molho de tomate e ingredientes frescos.','assets/recipe-default.svg','Higienize e corte macarrão, peito de frango, molho de tomate, cebola, queijo parmesão. Cozinhe ou asse até que os ingredientes estejam macios e bem incorporados. Prove, ajuste o sal e sirva quente.',30,'Jantar'),
('Sanduíche natural de frango','Sanduíche natural de frango: preparo caseiro com p\u00e3o de forma, peito de frango, cenoura e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte p\u00e3o de forma, peito de frango, cenoura, requeijão, alface. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',15,'Lanches'),
('Pão de queijo caseiro','Pão de queijo caseiro: preparo caseiro com polvilho doce, leite, ovos e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte polvilho doce, leite, ovos, queijo meia cura, óleo. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',40,'Lanches'),
('Bolinho de arroz','Bolinho de arroz: preparo caseiro com arroz cozido, ovos, farinha de trigo e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte arroz cozido, ovos, farinha de trigo, queijo parmesão, salsinha. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',25,'Lanches'),
('Patê de atum','Patê de atum: preparo caseiro com atum em conserva, maionese, cenoura e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte atum em conserva, maionese, cenoura, limão, salsinha. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',10,'Lanches'),
('Wrap de legumes','Wrap de legumes: preparo caseiro com tortilha, abobrinha, cenoura e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte tortilha, abobrinha, cenoura, pimentão, queijo minas. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',20,'Lanches'),
('Pastel assado de queijo','Pastel assado de queijo: preparo caseiro com massa para pastel, queijo muçarela, tomate e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte massa para pastel, queijo muçarela, tomate, ovos, orégano. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',35,'Lanches'),
('Salada de frutas','Salada de frutas: preparo caseiro com banana, maçã, mamão e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte banana, maçã, mamão, laranja, uva. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',15,'Lanches'),
('Creme de abacate','Creme de abacate: preparo caseiro com abacate, leite, limão e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte abacate, leite, limão, mel, iogurte natural. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',8,'Lanches'),
('Bolo de cenoura','Bolo de cenoura: preparo caseiro com cenoura, ovos, farinha de trigo e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte cenoura, ovos, farinha de trigo, açúcar, chocolate em pó. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',55,'Lanches'),
('Cookies de aveia e banana','Cookies de aveia e banana: preparo caseiro com banana, aveia em flocos, chocolate em gotas e ingredientes frescos.','assets/recipe-default.svg','Prepare e corte banana, aveia em flocos, chocolate em gotas, canela, mel. Misture ou recheie o p\u00e3o/massa com os ingredientes, aqueça ou asse até dourar quando necessário e sirva.',25,'Lanches'),
('Mousse de maracujá','Mousse de maracujá: preparo caseiro com leite condensado, creme de leite, maracujá e ingredientes frescos.','assets/recipe-default.svg','Misture leite condensado, creme de leite, maracujá, açúcar, Água até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',15,'Sobremesas'),
('Pudim de leite','Pudim de leite: preparo caseiro com leite condensado, leite, ovos e ingredientes frescos.','assets/recipe-default.svg','Misture leite condensado, leite, ovos, açúcar, baunilha até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',75,'Sobremesas'),
('Maçã assada com canela','Maçã assada com canela: preparo caseiro com maçã, canela, mel e ingredientes frescos.','assets/recipe-default.svg','Misture maçã, canela, mel, aveia em flocos, manteiga até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',30,'Sobremesas'),
('Brigadeiro de panela','Brigadeiro de panela: preparo caseiro com leite condensado, chocolate em pó, manteiga e ingredientes frescos.','assets/recipe-default.svg','Misture leite condensado, chocolate em pó, manteiga, chocolate granulado, creme de leite até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',20,'Sobremesas'),
('Banana caramelizada','Banana caramelizada: preparo caseiro com banana, açúcar, manteiga e ingredientes frescos.','assets/recipe-default.svg','Misture banana, açúcar, manteiga, canela, limão até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',15,'Sobremesas'),
('Arroz-doce cremoso','Arroz-doce cremoso: preparo caseiro com arroz, leite, açúcar e ingredientes frescos.','assets/recipe-default.svg','Misture arroz, leite, açúcar, canela, leite condensado até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',45,'Sobremesas'),
('Torta de limão','Torta de limão: preparo caseiro com biscoito maisena, manteiga, leite condensado e ingredientes frescos.','assets/recipe-default.svg','Misture biscoito maisena, manteiga, leite condensado, creme de leite, limão até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',60,'Sobremesas'),
('Gelatina com frutas','Gelatina com frutas: preparo caseiro com gelatina, morango, uva e ingredientes frescos.','assets/recipe-default.svg','Misture gelatina, morango, uva, maçã, Água até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',15,'Sobremesas'),
('Cocada de forno','Cocada de forno: preparo caseiro com coco ralado, leite condensado, ovos e ingredientes frescos.','assets/recipe-default.svg','Misture coco ralado, leite condensado, ovos, manteiga, baunilha até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',35,'Sobremesas'),
('Creme de manga','Creme de manga: preparo caseiro com manga, iogurte natural, creme de leite e ingredientes frescos.','assets/recipe-default.svg','Misture manga, iogurte natural, creme de leite, mel, limão até formar uma preparação homogênea. Cozinhe ou leve à geladeira conforme necessário até atingir a textura desejada. Sirva em porções.',10,'Sobremesas');

INSERT INTO ingredientes_receitas (receita_id,nome_ingrediente,quantidade,unidade)
SELECT r.id,v.nome_ingrediente,v.quantidade,v.unidade FROM receitas r JOIN (
SELECT 'Panqueca de banana' AS nome_receita,'Banana' AS nome_ingrediente,1 AS quantidade,'un' AS unidade
UNION ALL
SELECT 'Panqueca de banana','Ovos','2','un'
UNION ALL
SELECT 'Panqueca de banana','Leite','100','ml'
UNION ALL
SELECT 'Panqueca de banana','Farinha de trigo','4','colheres'
UNION ALL
SELECT 'Panqueca de banana','Canela','1','colher'
UNION ALL
SELECT 'Omelete de queijo e tomate','Ovos','3','un'
UNION ALL
SELECT 'Omelete de queijo e tomate','Queijo muçarela','50','g'
UNION ALL
SELECT 'Omelete de queijo e tomate','Tomate','1','un'
UNION ALL
SELECT 'Omelete de queijo e tomate','Cebola','0.25','un'
UNION ALL
SELECT 'Omelete de queijo e tomate','Azeite','1','colher'
UNION ALL
SELECT 'Mingau de aveia com maçã','Leite','250','ml'
UNION ALL
SELECT 'Mingau de aveia com maçã','Aveia em flocos','4','colheres'
UNION ALL
SELECT 'Mingau de aveia com maçã','Maçã','1','un'
UNION ALL
SELECT 'Mingau de aveia com maçã','Canela','1','colher'
UNION ALL
SELECT 'Mingau de aveia com maçã','Mel','1','colher'
UNION ALL
SELECT 'Tapioca de queijo','Goma de tapioca','4','colheres'
UNION ALL
SELECT 'Tapioca de queijo','Queijo muçarela','60','g'
UNION ALL
SELECT 'Tapioca de queijo','Tomate','0.5','un'
UNION ALL
SELECT 'Tapioca de queijo','Orégano','1','colher'
UNION ALL
SELECT 'Tapioca de queijo','Manteiga','1','colher'
UNION ALL
SELECT 'Vitamina de mamão','Mamão','0.5','un'
UNION ALL
SELECT 'Vitamina de mamão','Leite','250','ml'
UNION ALL
SELECT 'Vitamina de mamão','Aveia em flocos','2','colheres'
UNION ALL
SELECT 'Vitamina de mamão','Banana','0.5','un'
UNION ALL
SELECT 'Vitamina de mamão','Mel','1','colher'
UNION ALL
SELECT 'Cuscuz com ovos','Flocão de milho','1','xícara'
UNION ALL
SELECT 'Cuscuz com ovos','Ovos','2','un'
UNION ALL
SELECT 'Cuscuz com ovos','Manteiga','1','colher'
UNION ALL
SELECT 'Cuscuz com ovos','Leite','2','colheres'
UNION ALL
SELECT 'Cuscuz com ovos','Cebolinha','1','colher'
UNION ALL
SELECT 'Iogurte com frutas e granola','Iogurte natural','170','g'
UNION ALL
SELECT 'Iogurte com frutas e granola','Morango','5','un'
UNION ALL
SELECT 'Iogurte com frutas e granola','Banana','0.5','un'
UNION ALL
SELECT 'Iogurte com frutas e granola','Granola','3','colheres'
UNION ALL
SELECT 'Iogurte com frutas e granola','Mel','1','colher'
UNION ALL
SELECT 'Pão de queijo de frigideira','Ovos','1','un'
UNION ALL
SELECT 'Pão de queijo de frigideira','Goma de tapioca','3','colheres'
UNION ALL
SELECT 'Pão de queijo de frigideira','Queijo parmesão','2','colheres'
UNION ALL
SELECT 'Pão de queijo de frigideira','Requeijão','1','colher'
UNION ALL
SELECT 'Pão de queijo de frigideira','Sal','1','pitada'
UNION ALL
SELECT 'Crepioca de espinafre','Ovos','2','un'
UNION ALL
SELECT 'Crepioca de espinafre','Goma de tapioca','2','colheres'
UNION ALL
SELECT 'Crepioca de espinafre','Espinafre','1','xícara'
UNION ALL
SELECT 'Crepioca de espinafre','Queijo minas','40','g'
UNION ALL
SELECT 'Crepioca de espinafre','Sal','1','pitada'
UNION ALL
SELECT 'Aveia dormida com manga','Aveia em flocos','4','colheres'
UNION ALL
SELECT 'Aveia dormida com manga','Leite','150','ml'
UNION ALL
SELECT 'Aveia dormida com manga','Manga','0.5','un'
UNION ALL
SELECT 'Aveia dormida com manga','Chia','1','colher'
UNION ALL
SELECT 'Aveia dormida com manga','Iogurte natural','2','colheres'
UNION ALL
SELECT 'Arroz, feijão e frango grelhado','Arroz','1','xícara'
UNION ALL
SELECT 'Arroz, feijão e frango grelhado','Feijão','1','xícara'
UNION ALL
SELECT 'Arroz, feijão e frango grelhado','Peito de frango','250','g'
UNION ALL
SELECT 'Arroz, feijão e frango grelhado','Alface','4','folhas'
UNION ALL
SELECT 'Arroz, feijão e frango grelhado','Tomate','1','un'
UNION ALL
SELECT 'Macarrão ao molho de tomate','Macarrão','200','g'
UNION ALL
SELECT 'Macarrão ao molho de tomate','Tomate','3','un'
UNION ALL
SELECT 'Macarrão ao molho de tomate','Alho','2','dentes'
UNION ALL
SELECT 'Macarrão ao molho de tomate','Cebola','0.5','un'
UNION ALL
SELECT 'Macarrão ao molho de tomate','Manjericão','5','folhas'
UNION ALL
SELECT 'Escondidinho de carne moída','Batata','500','g'
UNION ALL
SELECT 'Escondidinho de carne moída','Carne moída','300','g'
UNION ALL
SELECT 'Escondidinho de carne moída','Leite','100','ml'
UNION ALL
SELECT 'Escondidinho de carne moída','Queijo muçarela','80','g'
UNION ALL
SELECT 'Escondidinho de carne moída','Tomate','1','un'
UNION ALL
SELECT 'Risoto de abóbora','Arroz arbóreo','1','xícara'
UNION ALL
SELECT 'Risoto de abóbora','Abóbora','250','g'
UNION ALL
SELECT 'Risoto de abóbora','Cebola','0.5','un'
UNION ALL
SELECT 'Risoto de abóbora','Queijo parmesão','40','g'
UNION ALL
SELECT 'Risoto de abóbora','Manteiga','1','colher'
UNION ALL
SELECT 'Peixe assado com legumes','Filé de peixe','400','g'
UNION ALL
SELECT 'Peixe assado com legumes','Batata','2','un'
UNION ALL
SELECT 'Peixe assado com legumes','Cenoura','1','un'
UNION ALL
SELECT 'Peixe assado com legumes','Limão','1','un'
UNION ALL
SELECT 'Peixe assado com legumes','Azeite','2','colheres'
UNION ALL
SELECT 'Lentilha com legumes','Lentilha','1','xícara'
UNION ALL
SELECT 'Lentilha com legumes','Cenoura','1','un'
UNION ALL
SELECT 'Lentilha com legumes','Cebola','0.5','un'
UNION ALL
SELECT 'Lentilha com legumes','Alho','2','dentes'
UNION ALL
SELECT 'Lentilha com legumes','Salsinha','2','colheres'
UNION ALL
SELECT 'Panqueca de carne','Leite','1','xícara'
UNION ALL
SELECT 'Panqueca de carne','Ovos','1','un'
UNION ALL
SELECT 'Panqueca de carne','Farinha de trigo','1','xícara'
UNION ALL
SELECT 'Panqueca de carne','Carne moída','250','g'
UNION ALL
SELECT 'Panqueca de carne','Molho de tomate','1','xícara'
UNION ALL
SELECT 'Salada de grão-de-bico','Grão-de-bico','250','g'
UNION ALL
SELECT 'Salada de grão-de-bico','Pepino','1','un'
UNION ALL
SELECT 'Salada de grão-de-bico','Tomate','2','un'
UNION ALL
SELECT 'Salada de grão-de-bico','Limão','1','un'
UNION ALL
SELECT 'Salada de grão-de-bico','Salsinha','2','colheres'
UNION ALL
SELECT 'Carne de panela com mandioca','Acém bovino','500','g'
UNION ALL
SELECT 'Carne de panela com mandioca','Mandioca','400','g'
UNION ALL
SELECT 'Carne de panela com mandioca','Tomate','2','un'
UNION ALL
SELECT 'Carne de panela com mandioca','Cebola','1','un'
UNION ALL
SELECT 'Carne de panela com mandioca','Alho','3','dentes'
UNION ALL
SELECT 'Berinjela recheada','Berinjela','2','un'
UNION ALL
SELECT 'Berinjela recheada','Tomate','2','un'
UNION ALL
SELECT 'Berinjela recheada','Cebola','0.5','un'
UNION ALL
SELECT 'Berinjela recheada','Queijo muçarela','80','g'
UNION ALL
SELECT 'Berinjela recheada','Azeite','1','colher'
UNION ALL
SELECT 'Sopa cremosa de legumes','Batata','2','un'
UNION ALL
SELECT 'Sopa cremosa de legumes','Cenoura','1','un'
UNION ALL
SELECT 'Sopa cremosa de legumes','Abobrinha','1','un'
UNION ALL
SELECT 'Sopa cremosa de legumes','Cebola','0.5','un'
UNION ALL
SELECT 'Sopa cremosa de legumes','Salsinha','2','colheres'
UNION ALL
SELECT 'Frango cremoso com milho','Peito de frango','300','g'
UNION ALL
SELECT 'Frango cremoso com milho','Milho verde','1','lata'
UNION ALL
SELECT 'Frango cremoso com milho','Creme de leite','1','caixa'
UNION ALL
SELECT 'Frango cremoso com milho','Cebola','0.5','un'
UNION ALL
SELECT 'Frango cremoso com milho','Alho','2','dentes'
UNION ALL
SELECT 'Omelete de forno com legumes','Ovos','4','un'
UNION ALL
SELECT 'Omelete de forno com legumes','Cenoura','1','un'
UNION ALL
SELECT 'Omelete de forno com legumes','Tomate','1','un'
UNION ALL
SELECT 'Omelete de forno com legumes','Queijo minas','80','g'
UNION ALL
SELECT 'Omelete de forno com legumes','Leite','3','colheres'
UNION ALL
SELECT 'Abobrinha gratinada','Abobrinha','2','un'
UNION ALL
SELECT 'Abobrinha gratinada','Creme de leite','1','caixa'
UNION ALL
SELECT 'Abobrinha gratinada','Queijo muçarela','100','g'
UNION ALL
SELECT 'Abobrinha gratinada','Alho','1','dente'
UNION ALL
SELECT 'Abobrinha gratinada','Orégano','1','colher'
UNION ALL
SELECT 'Caldo de mandioca com carne','Mandioca','500','g'
UNION ALL
SELECT 'Caldo de mandioca com carne','Acém bovino','250','g'
UNION ALL
SELECT 'Caldo de mandioca com carne','Cebola','1','un'
UNION ALL
SELECT 'Caldo de mandioca com carne','Alho','2','dentes'
UNION ALL
SELECT 'Caldo de mandioca com carne','Cebolinha','2','colheres'
UNION ALL
SELECT 'Quiche de espinafre','Massa para torta','1','un'
UNION ALL
SELECT 'Quiche de espinafre','Espinafre','1','maço'
UNION ALL
SELECT 'Quiche de espinafre','Ovos','3','un'
UNION ALL
SELECT 'Quiche de espinafre','Creme de leite','1','caixa'
UNION ALL
SELECT 'Quiche de espinafre','Queijo parmesão','50','g'
UNION ALL
SELECT 'Peixe ao leite de coco','Filé de peixe','400','g'
UNION ALL
SELECT 'Peixe ao leite de coco','Leite de coco','200','ml'
UNION ALL
SELECT 'Peixe ao leite de coco','Tomate','2','un'
UNION ALL
SELECT 'Peixe ao leite de coco','Cebola','1','un'
UNION ALL
SELECT 'Peixe ao leite de coco','Coentro','2','colheres'
UNION ALL
SELECT 'Abóbora assada com grão-de-bico','Abóbora','400','g'
UNION ALL
SELECT 'Abóbora assada com grão-de-bico','Grão-de-bico','200','g'
UNION ALL
SELECT 'Abóbora assada com grão-de-bico','Azeite','2','colheres'
UNION ALL
SELECT 'Abóbora assada com grão-de-bico','Alho','2','dentes'
UNION ALL
SELECT 'Abóbora assada com grão-de-bico','Salsinha','2','colheres'
UNION ALL
SELECT 'Torta rápida de legumes','Leite','1','xícara'
UNION ALL
SELECT 'Torta rápida de legumes','Ovos','2','un'
UNION ALL
SELECT 'Torta rápida de legumes','Farinha de trigo','2','xícaras'
UNION ALL
SELECT 'Torta rápida de legumes','Cenoura','1','un'
UNION ALL
SELECT 'Torta rápida de legumes','Ervilha','1','xícara'
UNION ALL
SELECT 'Macarrão de panela com frango','Macarrão','250','g'
UNION ALL
SELECT 'Macarrão de panela com frango','Peito de frango','200','g'
UNION ALL
SELECT 'Macarrão de panela com frango','Molho de tomate','1','xícara'
UNION ALL
SELECT 'Macarrão de panela com frango','Cebola','0.5','un'
UNION ALL
SELECT 'Macarrão de panela com frango','Queijo parmesão','30','g'
UNION ALL
SELECT 'Sanduíche natural de frango','Pão de forma','4','fatias'
UNION ALL
SELECT 'Sanduíche natural de frango','Peito de frango','150','g'
UNION ALL
SELECT 'Sanduíche natural de frango','Cenoura','0.5','un'
UNION ALL
SELECT 'Sanduíche natural de frango','Requeijão','2','colheres'
UNION ALL
SELECT 'Sanduíche natural de frango','Alface','2','folhas'
UNION ALL
SELECT 'Pão de queijo caseiro','Polvilho doce','2','xícaras'
UNION ALL
SELECT 'Pão de queijo caseiro','Leite','100','ml'
UNION ALL
SELECT 'Pão de queijo caseiro','Ovos','2','un'
UNION ALL
SELECT 'Pão de queijo caseiro','Queijo meia cura','150','g'
UNION ALL
SELECT 'Pão de queijo caseiro','óleo','2','colheres'
UNION ALL
SELECT 'Bolinho de arroz','Arroz cozido','2','xícaras'
UNION ALL
SELECT 'Bolinho de arroz','Ovos','1','un'
UNION ALL
SELECT 'Bolinho de arroz','Farinha de trigo','3','colheres'
UNION ALL
SELECT 'Bolinho de arroz','Queijo parmesão','40','g'
UNION ALL
SELECT 'Bolinho de arroz','Salsinha','2','colheres'
UNION ALL
SELECT 'Patê de atum','Atum em conserva','1','lata'
UNION ALL
SELECT 'Patê de atum','Maionese','2','colheres'
UNION ALL
SELECT 'Patê de atum','Cenoura','0.5','un'
UNION ALL
SELECT 'Patê de atum','Limão','0.5','un'
UNION ALL
SELECT 'Patê de atum','Salsinha','1','colher'
UNION ALL
SELECT 'Wrap de legumes','Tortilha','2','un'
UNION ALL
SELECT 'Wrap de legumes','Abobrinha','0.5','un'
UNION ALL
SELECT 'Wrap de legumes','Cenoura','0.5','un'
UNION ALL
SELECT 'Wrap de legumes','Pimentão','0.5','un'
UNION ALL
SELECT 'Wrap de legumes','Queijo minas','50','g'
UNION ALL
SELECT 'Pastel assado de queijo','Massa para pastel','6','un'
UNION ALL
SELECT 'Pastel assado de queijo','Queijo muçarela','100','g'
UNION ALL
SELECT 'Pastel assado de queijo','Tomate','1','un'
UNION ALL
SELECT 'Pastel assado de queijo','Ovos','1','un'
UNION ALL
SELECT 'Pastel assado de queijo','Orégano','1','colher'
UNION ALL
SELECT 'Salada de frutas','Banana','1','un'
UNION ALL
SELECT 'Salada de frutas','Maçã','1','un'
UNION ALL
SELECT 'Salada de frutas','Mamão','0.5','un'
UNION ALL
SELECT 'Salada de frutas','Laranja','2','un'
UNION ALL
SELECT 'Salada de frutas','Uva','100','g'
UNION ALL
SELECT 'Creme de abacate','Abacate','1','un'
UNION ALL
SELECT 'Creme de abacate','Leite','100','ml'
UNION ALL
SELECT 'Creme de abacate','Limão','0.5','un'
UNION ALL
SELECT 'Creme de abacate','Mel','1','colher'
UNION ALL
SELECT 'Creme de abacate','Iogurte natural','2','colheres'
UNION ALL
SELECT 'Bolo de cenoura','Cenoura','2','un'
UNION ALL
SELECT 'Bolo de cenoura','Ovos','3','un'
UNION ALL
SELECT 'Bolo de cenoura','Farinha de trigo','2','xícaras'
UNION ALL
SELECT 'Bolo de cenoura','Açúcar','1.5','xícara'
UNION ALL
SELECT 'Bolo de cenoura','Chocolate em pó','3','colheres'
UNION ALL
SELECT 'Cookies de aveia e banana','Banana','2','un'
UNION ALL
SELECT 'Cookies de aveia e banana','Aveia em flocos','1','xícara'
UNION ALL
SELECT 'Cookies de aveia e banana','Chocolate em gotas','50','g'
UNION ALL
SELECT 'Cookies de aveia e banana','Canela','1','colher'
UNION ALL
SELECT 'Cookies de aveia e banana','Mel','1','colher'
UNION ALL
SELECT 'Mousse de maracujá','Leite condensado','1','lata'
UNION ALL
SELECT 'Mousse de maracujá','Creme de leite','1','caixa'
UNION ALL
SELECT 'Mousse de maracujá','Maracujá','2','un'
UNION ALL
SELECT 'Mousse de maracujá','Açúcar','2','colheres'
UNION ALL
SELECT 'Mousse de maracujá','Água','50','ml'
UNION ALL
SELECT 'Pudim de leite','Leite condensado','1','lata'
UNION ALL
SELECT 'Pudim de leite','Leite','2','medidas'
UNION ALL
SELECT 'Pudim de leite','Ovos','3','un'
UNION ALL
SELECT 'Pudim de leite','Açúcar','1','xícara'
UNION ALL
SELECT 'Pudim de leite','Baunilha','1','colher'
UNION ALL
SELECT 'Maçã assada com canela','Maçã','4','un'
UNION ALL
SELECT 'Maçã assada com canela','Canela','1','colher'
UNION ALL
SELECT 'Maçã assada com canela','Mel','2','colheres'
UNION ALL
SELECT 'Maçã assada com canela','Aveia em flocos','2','colheres'
UNION ALL
SELECT 'Maçã assada com canela','Manteiga','1','colher'
UNION ALL
SELECT 'Brigadeiro de panela','Leite condensado','1','lata'
UNION ALL
SELECT 'Brigadeiro de panela','Chocolate em pó','3','colheres'
UNION ALL
SELECT 'Brigadeiro de panela','Manteiga','1','colher'
UNION ALL
SELECT 'Brigadeiro de panela','Chocolate granulado','50','g'
UNION ALL
SELECT 'Brigadeiro de panela','Creme de leite','2','colheres'
UNION ALL
SELECT 'Banana caramelizada','Banana','4','un'
UNION ALL
SELECT 'Banana caramelizada','Açúcar','3','colheres'
UNION ALL
SELECT 'Banana caramelizada','Manteiga','1','colher'
UNION ALL
SELECT 'Banana caramelizada','Canela','1','colher'
UNION ALL
SELECT 'Banana caramelizada','Limão','0.5','un'
UNION ALL
SELECT 'Arroz-doce cremoso','Arroz','1','xícara'
UNION ALL
SELECT 'Arroz-doce cremoso','Leite','700','ml'
UNION ALL
SELECT 'Arroz-doce cremoso','Açúcar','0.5','xícara'
UNION ALL
SELECT 'Arroz-doce cremoso','Canela','1','colher'
UNION ALL
SELECT 'Arroz-doce cremoso','Leite condensado','0.5','lata'
UNION ALL
SELECT 'Torta de limão','Biscoito maisena','200','g'
UNION ALL
SELECT 'Torta de limão','Manteiga','80','g'
UNION ALL
SELECT 'Torta de limão','Leite condensado','1','lata'
UNION ALL
SELECT 'Torta de limão','Creme de leite','1','caixa'
UNION ALL
SELECT 'Torta de limão','Limão','3','un'
UNION ALL
SELECT 'Gelatina com frutas','Gelatina','1','caixa'
UNION ALL
SELECT 'Gelatina com frutas','Morango','100','g'
UNION ALL
SELECT 'Gelatina com frutas','Uva','100','g'
UNION ALL
SELECT 'Gelatina com frutas','Maçã','1','un'
UNION ALL
SELECT 'Gelatina com frutas','Água','500','ml'
UNION ALL
SELECT 'Cocada de forno','Coco ralado','200','g'
UNION ALL
SELECT 'Cocada de forno','Leite condensado','1','lata'
UNION ALL
SELECT 'Cocada de forno','Ovos','2','un'
UNION ALL
SELECT 'Cocada de forno','Manteiga','1','colher'
UNION ALL
SELECT 'Cocada de forno','Baunilha','1','colher'
UNION ALL
SELECT 'Creme de manga','Manga','2','un'
UNION ALL
SELECT 'Creme de manga','Iogurte natural','170','g'
UNION ALL
SELECT 'Creme de manga','Creme de leite','0.5','caixa'
UNION ALL
SELECT 'Creme de manga','Mel','1','colher'
UNION ALL
SELECT 'Creme de manga','Limão','0.5','un') v ON v.nome_receita=r.nome;

-- Remove apenas os 100 itens desta carga para a conta demo; outros alimentos ficam preservados.
DELETE FROM alimentos WHERE usuario_id=@friggo_demo_user AND nome IN ('Abacate','Abacaxi','Acerola','Banana','Caqui','Goiaba','Kiwi','Laranja','Limão','Maçã','Mamão','Manga','Melancia','Morango','Uva','Abobrinha','Alface','Batata','Batata-doce','Berinjela','Brócolis','Cebola','Cenoura','Chuchu','Couve','Espinafre','Mandioca','Pepino','Pimentão','Tomate','Acém bovino','Carne moída','Coxão mole','Linguiça','Peito de frango','Sobrecoxa de frango','Filé de peixe','Salmão','Atum em conserva','Presunto','Bacon','Carne suína','Leite','Iogurte natural','Queijo muçarela','Queijo minas','Queijo parmesão','Requeijão','Creme de leite','Manteiga','Leite condensado','Coalhada','Cream cheese','Queijo meia cura','Água mineral','Água de coco','Suco de laranja','Suco de uva','Café pronto','Chá gelado','Leite vegetal','Refrigerante','Água tônica','Suco de maçã','Bebida láctea','Polpa de maracujá','Arroz','Arroz arbóreo','Feijão','Lentilha','Grão-de-bico','Aveia em flocos','Macarrão','Farinha de trigo','Fubá','Flocão de milho','Quinoa','Polvilho doce','Ervilha congelada','Milho verde','Mix de legumes','Mandioca congelada','Polpa de acerola','Polpa de maracujá','Morango congelado','Pão de queijo congelado','Peixe congelado','Frango em cubos','Brócolis congelado','Hambúrguer','Açúcar','Azeite','Alho','Sal','Canela','Mel','Granola','Goma de tapioca','Ovos','Pão de forma');
INSERT INTO alimentos (usuario_id,nome,categoria,quantidade,unidade,validade,observacoes)
SELECT @friggo_demo_user,v.nome,v.categoria,v.quantidade,v.unidade,DATE_ADD(CURDATE(),INTERVAL v.dias DAY),'Carga de demonstração FRIGGO'
FROM (
SELECT 'Abacate' AS nome,'Frutas' AS categoria,1 AS quantidade,'un' AS unidade,-2 AS dias
UNION ALL
SELECT 'Abacaxi','Frutas',2,'kg',0
UNION ALL
SELECT 'Acerola','Frutas',250,'g',2
UNION ALL
SELECT 'Banana','Frutas',500,'L',5
UNION ALL
SELECT 'Caqui','Frutas',750,'ml',10
UNION ALL
SELECT 'Goiaba','Frutas',1,'un',20
UNION ALL
SELECT 'Kiwi','Frutas',2,'kg',30
UNION ALL
SELECT 'Laranja','Frutas',250,'g',45
UNION ALL
SELECT 'Limão','Frutas',500,'L',-2
UNION ALL
SELECT 'Maçã','Frutas',750,'ml',0
UNION ALL
SELECT 'Mamão','Frutas',1,'un',2
UNION ALL
SELECT 'Manga','Frutas',2,'kg',5
UNION ALL
SELECT 'Melancia','Frutas',250,'g',10
UNION ALL
SELECT 'Morango','Frutas',500,'L',20
UNION ALL
SELECT 'Uva','Frutas',750,'ml',30
UNION ALL
SELECT 'Abobrinha','Verduras e legumes',1,'un',14
UNION ALL
SELECT 'Alface','Verduras e legumes',2,'kg',-1
UNION ALL
SELECT 'Batata','Verduras e legumes',250,'g',0
UNION ALL
SELECT 'Batata-doce','Verduras e legumes',500,'L',2
UNION ALL
SELECT 'Berinjela','Verduras e legumes',750,'ml',3
UNION ALL
SELECT 'Brócolis','Verduras e legumes',1,'un',5
UNION ALL
SELECT 'Cebola','Verduras e legumes',2,'kg',7
UNION ALL
SELECT 'Cenoura','Verduras e legumes',250,'g',10
UNION ALL
SELECT 'Chuchu','Verduras e legumes',500,'L',14
UNION ALL
SELECT 'Couve','Verduras e legumes',750,'ml',-1
UNION ALL
SELECT 'Espinafre','Verduras e legumes',1,'un',0
UNION ALL
SELECT 'Mandioca','Verduras e legumes',2,'kg',2
UNION ALL
SELECT 'Pepino','Verduras e legumes',250,'g',3
UNION ALL
SELECT 'Pimentão','Verduras e legumes',500,'L',5
UNION ALL
SELECT 'Tomate','Verduras e legumes',750,'ml',7
UNION ALL
SELECT 'Acém bovino','Carnes',1,'g',-2
UNION ALL
SELECT 'Carne moída','Carnes',2,'kg',0
UNION ALL
SELECT 'Coxão mole','Carnes',250,'un',2
UNION ALL
SELECT 'Linguiça','Carnes',500,'g',5
UNION ALL
SELECT 'Peito de frango','Carnes',750,'ml',10
UNION ALL
SELECT 'Sobrecoxa de frango','Carnes',1,'g',20
UNION ALL
SELECT 'Filé de peixe','Carnes',2,'kg',-2
UNION ALL
SELECT 'Salmão','Carnes',250,'un',0
UNION ALL
SELECT 'Atum em conserva','Carnes',500,'g',2
UNION ALL
SELECT 'Presunto','Carnes',750,'ml',5
UNION ALL
SELECT 'Bacon','Carnes',1,'g',10
UNION ALL
SELECT 'Carne suína','Carnes',2,'kg',20
UNION ALL
SELECT 'Leite','Laticínios',250,'un',-1
UNION ALL
SELECT 'Iogurte natural','Laticínios',500,'g',0
UNION ALL
SELECT 'Queijo muçarela','Laticínios',750,'ml',2
UNION ALL
SELECT 'Queijo minas','Laticínios',1,'g',5
UNION ALL
SELECT 'Queijo parmesão','Laticínios',2,'kg',7
UNION ALL
SELECT 'Requeijão','Laticínios',250,'un',10
UNION ALL
SELECT 'Creme de leite','Laticínios',500,'g',14
UNION ALL
SELECT 'Manteiga','Laticínios',750,'ml',-1
UNION ALL
SELECT 'Leite condensado','Laticínios',1,'g',0
UNION ALL
SELECT 'Coalhada','Laticínios',2,'kg',2
UNION ALL
SELECT 'Cream cheese','Laticínios',250,'un',5
UNION ALL
SELECT 'Queijo meia cura','Laticínios',500,'g',7
UNION ALL
SELECT 'Água mineral','Bebidas',750,'ml',0
UNION ALL
SELECT 'Água de coco','Bebidas',1,'un',5
UNION ALL
SELECT 'Suco de laranja','Bebidas',2,'kg',10
UNION ALL
SELECT 'Suco de uva','Bebidas',250,'g',20
UNION ALL
SELECT 'Café pronto','Bebidas',500,'L',30
UNION ALL
SELECT 'Chá gelado','Bebidas',750,'ml',60
UNION ALL
SELECT 'Leite vegetal','Bebidas',1,'un',0
UNION ALL
SELECT 'Refrigerante','Bebidas',2,'kg',5
UNION ALL
SELECT 'Água tônica','Bebidas',250,'g',10
UNION ALL
SELECT 'Suco de maçã','Bebidas',500,'L',20
UNION ALL
SELECT 'Bebida láctea','Bebidas',750,'ml',30
UNION ALL
SELECT 'Polpa de maracujá','Bebidas',1,'un',60
UNION ALL
SELECT 'Arroz','Grãos e cereais',2,'kg',60
UNION ALL
SELECT 'Arroz arbóreo','Grãos e cereais',250,'un',90
UNION ALL
SELECT 'Feijão','Grãos e cereais',500,'g',120
UNION ALL
SELECT 'Lentilha','Grãos e cereais',750,'ml',180
UNION ALL
SELECT 'Grão-de-bico','Grãos e cereais',1,'g',30
UNION ALL
SELECT 'Aveia em flocos','Grãos e cereais',2,'kg',60
UNION ALL
SELECT 'Macarrão','Grãos e cereais',250,'un',90
UNION ALL
SELECT 'Farinha de trigo','Grãos e cereais',500,'g',120
UNION ALL
SELECT 'Fubá','Grãos e cereais',750,'ml',180
UNION ALL
SELECT 'Flocão de milho','Grãos e cereais',1,'g',30
UNION ALL
SELECT 'Quinoa','Grãos e cereais',2,'kg',60
UNION ALL
SELECT 'Polvilho doce','Grãos e cereais',250,'un',90
UNION ALL
SELECT 'Ervilha congelada','Congelados',500,'g',90
UNION ALL
SELECT 'Milho verde','Congelados',750,'ml',120
UNION ALL
SELECT 'Mix de legumes','Congelados',1,'g',10
UNION ALL
SELECT 'Mandioca congelada','Congelados',2,'kg',30
UNION ALL
SELECT 'Polpa de acerola','Congelados',250,'un',60
UNION ALL
SELECT 'Polpa de maracujá','Congelados',500,'g',90
UNION ALL
SELECT 'Morango congelado','Congelados',750,'ml',120
UNION ALL
SELECT 'Pão de queijo congelado','Congelados',1,'g',10
UNION ALL
SELECT 'Peixe congelado','Congelados',2,'kg',30
UNION ALL
SELECT 'Frango em cubos','Congelados',250,'un',60
UNION ALL
SELECT 'Brócolis congelado','Congelados',500,'g',90
UNION ALL
SELECT 'Hambúrguer','Congelados',750,'ml',120
UNION ALL
SELECT 'Açúcar','Outros',1,'un',0
UNION ALL
SELECT 'Azeite','Outros',2,'kg',10
UNION ALL
SELECT 'Alho','Outros',250,'g',30
UNION ALL
SELECT 'Sal','Outros',500,'L',60
UNION ALL
SELECT 'Canela','Outros',750,'ml',90
UNION ALL
SELECT 'Mel','Outros',1,'un',120
UNION ALL
SELECT 'Granola','Outros',2,'kg',0
UNION ALL
SELECT 'Goma de tapioca','Outros',250,'g',10
UNION ALL
SELECT 'Ovos','Outros',500,'L',30
UNION ALL
SELECT 'Pão de forma','Outros',750,'ml',60) v WHERE @friggo_demo_user IS NOT NULL;
COMMIT;

-- Total incluído: 50 receitas, 250 linhas em ingredientes_receitas e 100 alimentos.

CREATE DATABASE IF NOT EXISTS friggo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE friggo;
CREATE TABLE IF NOT EXISTS usuarios (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, nome VARCHAR(120) NOT NULL,
 email VARCHAR(180) NOT NULL UNIQUE, senha VARCHAR(255) NOT NULL,
 quantidade_pessoas TINYINT UNSIGNED NOT NULL DEFAULT 1,
 tipo_usuario ENUM('user','admin') NOT NULL DEFAULT 'user',
 data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX idx_usuarios_nome (nome)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS alimentos (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, usuario_id INT UNSIGNED NOT NULL,
 nome VARCHAR(120) NOT NULL, categoria VARCHAR(60) NOT NULL DEFAULT 'Outros',
 quantidade DECIMAL(10,2) NOT NULL DEFAULT 1, unidade VARCHAR(20) NOT NULL DEFAULT 'un',
 validade DATE NOT NULL, observacoes VARCHAR(500) NULL,
 data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_alimentos_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
 INDEX idx_alimentos_usuario_validade (usuario_id, validade), INDEX idx_alimentos_categoria(categoria)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS receitas (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, nome VARCHAR(150) NOT NULL,
 descricao VARCHAR(500) NOT NULL, imagem VARCHAR(255) NULL, modo_preparo TEXT NOT NULL,
 tempo_preparo SMALLINT UNSIGNED NOT NULL DEFAULT 30, categoria VARCHAR(40) NOT NULL,
 data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX idx_receitas_categoria(categoria), INDEX idx_receitas_nome(nome)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS ingredientes_receitas (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, receita_id INT UNSIGNED NOT NULL,
 nome_ingrediente VARCHAR(120) NOT NULL, quantidade DECIMAL(10,2) NOT NULL DEFAULT 1,
 unidade VARCHAR(20) NOT NULL DEFAULT 'un',
 CONSTRAINT fk_ingredientes_receita FOREIGN KEY (receita_id) REFERENCES receitas(id) ON DELETE CASCADE,
 INDEX idx_ingredientes_nome(nome_ingrediente)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS tokens_recuperacao (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, usuario_id INT UNSIGNED NOT NULL,
 token_hash CHAR(64) NOT NULL, expiracao DATETIME NOT NULL, utilizado TINYINT(1) NOT NULL DEFAULT 0,
 criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_token_usuario FOREIGN KEY(usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
 UNIQUE KEY uq_token_hash(token_hash), INDEX idx_token_expira(expiracao, utilizado)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS planejamento_refeicoes (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 usuario_id INT UNSIGNED NOT NULL,
 receita_id INT UNSIGNED NOT NULL,
 data_refeicao DATE NOT NULL,
 periodo ENUM('cafe_manha','almoco','jantar') NOT NULL,
 criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_plano_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
 CONSTRAINT fk_plano_receita FOREIGN KEY (receita_id) REFERENCES receitas(id) ON DELETE CASCADE,
 UNIQUE KEY uq_plano_slot (usuario_id,data_refeicao,periodo),
 INDEX idx_plano_semana (usuario_id,data_refeicao)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS lista_compras (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 usuario_id INT UNSIGNED NOT NULL,
 semana_inicio DATE NOT NULL,
 nome_ingrediente VARCHAR(120) NOT NULL,
 quantidade DECIMAL(10,2) NOT NULL DEFAULT 1,
 unidade VARCHAR(20) NOT NULL DEFAULT 'un',
 comprado TINYINT(1) NOT NULL DEFAULT 0,
 atualizado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 CONSTRAINT fk_compras_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
 UNIQUE KEY uq_compras_item (usuario_id,semana_inicio,nome_ingrediente,unidade),
 INDEX idx_compras_semana (usuario_id,semana_inicio,comprado)
) ENGINE=InnoDB;

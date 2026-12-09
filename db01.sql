CREATE DATABASE IF NOT EXISTS `evento`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `evento`;

-- Estrutura correspondente ao modelo UsuarioInDB.
-- IF NOT EXISTS não altera a estrutura de uma tabela já existente.
CREATE TABLE IF NOT EXISTS usuarios (
  username VARCHAR(255) NOT NULL PRIMARY KEY,
  email VARCHAR(255) NULL,
  full_name VARCHAR(255) NULL,
  disabled BOOLEAN NOT NULL DEFAULT FALSE,
  hashed_password VARCHAR(255) NOT NULL
);

INSERT INTO usuarios (username, hashed_password, email, full_name, disabled)
VALUES (
  'admin',
  'pbkdf2_sha256$600000$K5NUReY4sfCrQzbQLYx5jA==$GpH9UhA9tooqUxeNU76S7BMUY9VzcXvIz/b1JiasbiM=',
  NULL,
  'Administrador',
  FALSE
)
ON DUPLICATE KEY UPDATE
  hashed_password = VALUES(hashed_password),
  email = VALUES(email),
  full_name = VALUES(full_name),
  disabled = VALUES(disabled);
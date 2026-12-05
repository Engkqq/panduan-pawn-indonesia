-- Schema latihan untuk data akun pemain.
-- Gunakan database lokal dan sesuaikan collation dengan kebijakan nama server.
CREATE TABLE IF NOT EXISTS players (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(24) NOT NULL,
    money INT NOT NULL DEFAULT 0,
    score INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    UNIQUE KEY uq_players_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

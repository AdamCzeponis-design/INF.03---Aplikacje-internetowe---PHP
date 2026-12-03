CREATE DATABASE IF NOT EXISTS `sklep_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `sklep_db`;

-- Tabela kategorii
CREATE TABLE IF NOT EXISTS `kategorie` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `nazwa` VARCHAR(50) NOT NULL
);

-- Tabela produktów
CREATE TABLE IF NOT EXISTS `produkty` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `nazwa` VARCHAR(100) NOT NULL,
    `opis` TEXT,
    `cena` DECIMAL(10,2) NOT NULL,
    `ilosc` INT NOT NULL DEFAULT 0,
    `plik_foto` VARCHAR(255),
    `kategoria_id` INT,
    FOREIGN KEY (`kategoria_id`) REFERENCES `kategorie`(`id`) ON DELETE CASCADE
);

-- Wstawienie przykładowych kategorii
INSERT INTO `kategorie` (`id`, `nazwa`) VALUES
(1, 'Laptopy'),
(2, 'Smartfony'),
(3, 'Akcesoria');

-- Wstawienie przykładowych produktów
INSERT INTO `produkty` (`nazwa`, `opis`, `cena`, `ilosc`, `plik_foto`, `kategoria_id`) VALUES
('Laptop Gamingowy', 'Mocny laptop do gier z szybkim ekranem.', 4500.00, 10, 'laptop_gaming.jpg', 1),
('Biurowy Ultrabook', 'Lekki i cichy laptop do pracy biurowej.', 2800.00, 5, 'ultrabook.jpg', 1),
('Smartphone Pro', 'Smartfon z dobrym aparatem i szybkim procesorem.', 3200.00, 0, 'smartphone_pro.jpg', 2),
('Mysz bezprzewodowa', 'Ergonomiczna mysz bez kabla.', 120.00, 25, 'mysz.jpg', 3),
('Klawiatura mechaniczna', 'Klawiatura z przełącznikami mechanicznymi.', 250.00, 8, 'klawiatura.jpg', 3);
CREATE TABLE `Products`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Code` INT NOT NULL,
    `Name` VARCHAR(255) NOT NULL,
    `Price` DECIMAL(8, 2) NOT NULL,
    `Entry date` DATE NOT NULL,
    `Brand` VARCHAR(255) NOT NULL,
    `Stock available` INT NOT NULL
);
ALTER TABLE
    `Products` ADD UNIQUE `products_code_unique`(`Code`);
CREATE TABLE `Invoices`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Invoice Number` BIGINT NOT NULL,
    `Purchase date` DATE NOT NULL,
    `Total amount` DECIMAL(8, 2) NOT NULL,
    `id_user` INT UNSIGNED NULL,
    `buyer_email` VARCHAR(255) NOT NULL
);
ALTER TABLE
    `Invoices` ADD UNIQUE `invoices_invoice number_unique`(`Invoice Number`);
CREATE TABLE `products_per_invoice`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Quantity` INT NOT NULL,
    `Total amount` DECIMAL(8, 2) NOT NULL,
    `id_product` INT UNSIGNED NOT NULL,
    `id_invoice` INT UNSIGNED NOT NULL
);
CREATE TABLE `shopping_cart`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Buyer Email` VARCHAR(255) NOT NULL
);
CREATE TABLE `product_shopping_cart`(
    `id_product` INT UNSIGNED NOT NULL,
    `id_shopping_cart` INT UNSIGNED NOT NULL,
    `Quantity` INT UNSIGNED NOT NULL
);
ALTER TABLE
    `product_shopping_cart` ADD UNIQUE `product_shopping_cart_id_product_id_shopping_cart_unique`(`id_product`, `id_shopping_cart`);
CREATE TABLE `Users`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Full name` VARCHAR(255) NOT NULL,
    `Email` VARCHAR(255) NOT NULL,
    `Registration date` DATE NOT NULL
);
ALTER TABLE
    `Users` ADD UNIQUE `users_email_unique`(`Email`);
CREATE TABLE `Reviews`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Comment` VARCHAR(255) NOT NULL,
    `Rating` INT UNSIGNED NOT NULL COMMENT 'Rango de 1-5',
    `Date` DATE NOT NULL,
    `id_user` INT UNSIGNED NOT NULL,
    `id_product` INT UNSIGNED NOT NULL
);
CREATE TABLE `payment_methods`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `method_type` VARCHAR(255) NOT NULL,
    `bank_name` VARCHAR(255) NULL
);
CREATE TABLE `invoice_payment`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `id_payment` INT UNSIGNED NOT NULL,
    `id_invoice` INT UNSIGNED NOT NULL,
    `Amount` DECIMAL(8, 2) NOT NULL
);
ALTER TABLE
    `Invoices` ADD CONSTRAINT `invoices_id_user_foreign` FOREIGN KEY(`id_user`) REFERENCES `Users`(`id`);
ALTER TABLE
    `Reviews` ADD CONSTRAINT `reviews_id_user_foreign` FOREIGN KEY(`id_user`) REFERENCES `Users`(`id`);
ALTER TABLE
    `product_shopping_cart` ADD CONSTRAINT `product_shopping_cart_id_shopping_cart_foreign` FOREIGN KEY(`id_shopping_cart`) REFERENCES `shopping_cart`(`id`);
ALTER TABLE
    `products_per_invoice` ADD CONSTRAINT `products_per_invoice_id_invoice_foreign` FOREIGN KEY(`id_invoice`) REFERENCES `Invoices`(`id`);
ALTER TABLE
    `products_per_invoice` ADD CONSTRAINT `products_per_invoice_id_product_foreign` FOREIGN KEY(`id_product`) REFERENCES `Products`(`id`);
ALTER TABLE
    `invoice_payment` ADD CONSTRAINT `invoice_payment_id_invoice_foreign` FOREIGN KEY(`id_invoice`) REFERENCES `Invoices`(`id`);
ALTER TABLE
    `Reviews` ADD CONSTRAINT `reviews_id_product_foreign` FOREIGN KEY(`id_product`) REFERENCES `Products`(`id`);
ALTER TABLE
    `product_shopping_cart` ADD CONSTRAINT `product_shopping_cart_id_product_foreign` FOREIGN KEY(`id_product`) REFERENCES `Products`(`id`);
ALTER TABLE
    `invoice_payment` ADD CONSTRAINT `invoice_payment_id_payment_foreign` FOREIGN KEY(`id_payment`) REFERENCES `payment_methods`(`id`);


/* Respuestas Preguntas Reflexivas:

### 1. Users e historial de compras

¿Cada factura debe tener relación con un usuario, o puede existir una factura sin cuenta?**

R/ Puede existir una factura sin un usuario registrado, ya que el sistema permite realizar compras como invitado.

¿Necesita una tabla intermedia? ¿Por qué?**

R/ No, porque la relación es N:1 desde Invoices hacia Users. Un usuario puede tener múltiples facturas, pero cada factura puede estar asociada como máximo a un usuario.

Ahora se relaciona mediante el ID del usuario, ¿es necesario mantener el correo del usuario como en el ejercicio anterior?**

R/ Sí, porque decidimos permitir compras como invitado. En estos casos, necesitamos el correo electrónico para enviar la confirmación de compra, la factura y mantener un medio de contacto.

2. Reviews

¿Una reseña puede existir sin un producto o sin un usuario?**

R/ No, porque cada reseña debe estar asociada a un producto existente y a un usuario registrado, lo que permite identificar su origen y contribuye a su confiabilidad.

3. Payment Methods

¿Cada factura debe tener exactamente un método de pago, o podría haber más de uno?**

R/ Una factura puede tener más de un método de pago, ya que el comprador podría dividir el monto entre diferentes métodos. Por esta razón, se establece una relación N:N mediante una tabla intermedia que registra el monto pagado con cada método.

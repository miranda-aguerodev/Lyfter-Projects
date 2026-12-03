-- -- SQLite

PRAGMA foreign_keys = ON;

CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    code INT NOT NULL UNIQUE,
    name VARCHAR(30) NOT NULL,
    price FLOAT NOT NULL,
    entry_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    brand VARCHAR(30) NOT NULL,
    stock SMALLINT NOT NULL CHECK (stock>=0)
    );

CREATE TABLE invoices (
    id INTEGER PRIMARY KEY,
    invoice_number BIGINT NOT NULL UNIQUE,
    purchase_date DATETIME NOT NULL, 
    total FLOAT NOT NULL,
    id_user INT REFERENCES users(id),
    buyer_email VARCHAR(40) NOT NULL
    );

CREATE TABLE users(
    id INTEGER PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(40) NOT NULL UNIQUE,
    registration_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE shopping_cart(
    id INTEGER PRIMARY KEY,
    email VARCHAR(40) NOT NULL
);    

CREATE TABLE reviews(
    id INTEGER PRIMARY KEY,
    comment TEXT NOT NULL,
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_user INT NOT NULL REFERENCES users(id),
    id_product INT NOT NULL REFERENCES products(id)
);

CREATE TABLE products_per_invoice(
    id INTEGER PRIMARY KEY,
    quantity SMALLINT NOT NULL CHECK (quantity>0),
    total FLOAT NOT NULL,
    id_product INT NOT NULL REFERENCES products(id),
    id_invoice INT NOT NULL REFERENCES invoices(id)
);

CREATE TABLE product_shopping_cart(
    id_product INT NOT NULL REFERENCES products(id),
    id_shopping_cart INT NOT NULL REFERENCES shopping_Cart(id),
    quantity SMALLINT NOT NULL CHECK (quantity>0),
    CONSTRAINT product_cart UNIQUE(id_shopping_cart, id_product)
);

CREATE TABLE payment_method(
    id INTEGER PRIMARY KEY,
    method_type VARCHAR(15) NOT NULL,
    bank_name VARCHAR(20)
    );

CREATE TABLE invoice_payment(
    id INTEGER PRIMARY KEY,
    id_payment INT NOT NULL REFERENCES payment_method(id),
    id_invoice INT NOT NULL REFERENCES invoices(id),
    amount FLOAT NOT NULL

);

/* Limitaciones Que Encontre

1. SQLite no respeta el límite de caracteres definido en VARCHAR(n). Decidí mantenerlo para indicar la longitud esperada, pero se podría utilizar un CHECK con LENGTH() para restringirla.

2. Los tipos INT, SMALLINT y BIGINT no tienen las mismas diferencias de tamaño y rango que en otros motores. Decidí mantenerlos según el tipo de dato que se quiere almacenar.

3. SQLite no tiene un tipo de dato específico para fechas. Utilicé DATETIME y CURRENT_TIMESTAMP para almacenar las fechas en un formato estándar.

4. El tipo FLOAT puede presentar problemas de precisión al trabajar con montos monetarios. Una alternativa sería almacenar los montos en centavos utilizando INTEGER, pero decidí mantener FLOAT para este ejercicio.

5. Las claves foráneas no están activadas por defecto en mi conexión. Para solucionar esto, utilicé PRAGMA foreign_keys = ON; y realicé pruebas para verificar su funcionamiento.

6. SQLite utiliza tipado dinámico, por lo que no siempre restringe los valores al tipo de dato declarado. Se pueden utilizar restricciones CHECK para realizar validaciones adicionales.

7. Generación automática de IDs: SQLite permite generar los IDs automáticamente utilizando INTEGER PRIMARY KEY, sin necesidad de agregar AUTOINCREMENT. Decidí utilizar esta opción porque cumple con los requerimientos del ejercicio.
*/

ALTER TABLE invoices
    ADD phone_number VARCHAR(15) NOT NULL DEFAULT '0000-0000';

ALTER TABLE invoices
    ADD employee_code INT NOT NULL DEFAULT 0;

PRAGMA table_info(products_per_invoice);

SELECT * FROM products;

SELECT * FROM products 
    WHERE price>50000;

SELECT * FROM products_per_invoice
WHERE id_product = 1;

SELECT id_product, SUM(quantity) AS Cantidad_Articulos_Total  FROM products_per_invoice
    GROUP BY id_product;

SELECT * FROM invoices 
    WHERE buyer_email='miranda@gmail.com';

SELECT * from invoices
    ORDER BY total DESC;

SELECT * FROM invoices 
    WHERE invoice_number=12222;


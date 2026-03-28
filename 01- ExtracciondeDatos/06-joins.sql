USE NORTHWND
GO

/*====================================================
 CREACION DE TABLAS NUEVAS A PARTIR DE NORTHWND
====================================================*/

-- crear tabla de categorias vacia con misma estructura
SELECT TOP 0 CategoryID, CategoryName
INTO categoriesnew
FROM Categories

-- agregar PK
ALTER TABLE categoriesnew
ADD CONSTRAINT pk_categories_new
PRIMARY KEY (CategoryID)


-- crear tabla de productos vacia
SELECT TOP 0 ProductID, ProductName, CategoryID
INTO productsnew
FROM Products

-- PK productos
ALTER TABLE productsnew
ADD CONSTRAINT pk_products_new
PRIMARY KEY (ProductID)

-- FK productos -> categorias
ALTER TABLE productsnew
ADD CONSTRAINT fk_products_categories
FOREIGN KEY (CategoryID)
REFERENCES categoriesnew (CategoryID)
ON DELETE CASCADE


/*====================================================
 INSERTS DE PRUEBA
====================================================*/

INSERT INTO categoriesnew(CategoryID, CategoryName)
VALUES
(1,'C1'),
(2,'C2'),
(3,'C3'),
(4,'C4')

INSERT INTO productsnew(ProductID, ProductName, CategoryID)
VALUES
(1,'P1',1),
(2,'P2',1),
(3,'P3',2),
(4,'P4',2),
(5,'P5',4),
(6,'P6',NULL)


/*====================================================
 JOINS
====================================================*/

-- inner join
SELECT *
FROM categoriesnew c
INNER JOIN productsnew p
ON p.CategoryID = c.CategoryID


-- left join
SELECT *
FROM categoriesnew c
LEFT JOIN productsnew p
ON p.CategoryID = c.CategoryID


-- categorias sin productos
SELECT *
FROM categoriesnew c
LEFT JOIN productsnew p
ON p.CategoryID = c.CategoryID
WHERE p.ProductID IS NULL


-- right join
SELECT *
FROM categoriesnew c
RIGHT JOIN productsnew p
ON p.CategoryID = c.CategoryID


-- otra forma (productos con o sin categoria)
SELECT *
FROM productsnew p
LEFT JOIN categoriesnew c
ON p.CategoryID = c.CategoryID


/*====================================================
 CREACION DE OTRA TABLA (ejemplo real)
====================================================*/

SELECT 
    CategoryID AS Numero,
    CategoryName AS Nombre,
    [Description] AS Descripcion
INTO categories_new
FROM Categories

-- PK
ALTER TABLE categories_new
ADD CONSTRAINT pk_categories_new2
PRIMARY KEY (Numero)


/*====================================================
 INSERT CON VALIDACION
====================================================*/

INSERT INTO categories_new
SELECT 
    c.CategoryID,
    c.CategoryName,
    c.Description
FROM Categories c
LEFT JOIN categories_new cn
ON c.CategoryID = cn.Numero
WHERE cn.Numero IS NULL


/*====================================================
 LIMPIEZA Y FORMATO
====================================================*/

-- eliminar datos
DELETE FROM categories_new

-- insertar en mayusculas
INSERT INTO categories_new
SELECT
    c.CategoryID,
    UPPER(c.CategoryName),
    UPPER(CAST(c.Description AS VARCHAR))
FROM Categories c
LEFT JOIN categories_new cn
ON c.CategoryID = cn.Numero
WHERE cn.Numero IS NULL


/*====================================================
 RESETEAR IDENTITY
====================================================*/

DBCC CHECKIDENT ('categories_new', RESEED, 0)


/*====================================================
 TRUNCATE (solo si no hay FK)
====================================================*/

TRUNCATE TABLE categories_new


/*====================================================
 FULL JOIN
====================================================*/

SELECT *
FROM categories_new c
FULL JOIN productsnew p
ON c.Numero = p.CategoryID
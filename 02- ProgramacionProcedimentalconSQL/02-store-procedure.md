# Store Procedure

## Fundamentos

¿Que es un Stored Procedure?

Es un bloque de codigo SQL que se guarda dentro de la base de datos (es decir, es un objeto de la DB) y se puede ejecutar cuando se necesite.

Es parecido a una funcion o metodo en programacion.

---

## Ventajas

1. Reutilizacion de codigo  
2. Mejor rendimiento  
3. Mayor seguridad (evita inyeccion SQL)  
4. Centraliza la logica del sistema  
5. Reduce el trafico entre app y servidor  

---

/*============== Variables =====================*/ 

DECLARE @Edad INT
SET @Edad = 42

SELECT @Edad AS Edad

PRINT CONCAT('La edad es: ', @Edad)


/* ============= Ejercicio con variables ===============*/
/*
  1. Declarar una variable precio
  2. Asignar 150
  3. Calcular iva 16%
  4. Mostrar total
*/

DECLARE @Precio MONEY = 150
DECLARE @Total MONEY

SET @Total = @Precio * 1.16

SELECT @Total AS Total


/* ============== IF / ELSE ====================*/

DECLARE @edad2 INT
SET @edad2 = 18

IF @edad2 >= 18
BEGIN
    PRINT 'Es mayor de edad'
END
ELSE
    PRINT 'Es menor'


/* ============ WHILE ==================*/

DECLARE @contador INT
DECLARE @contador2 INT = 1

SET @contador = 1

WHILE @contador <= 5
BEGIN
    WHILE @contador2 <= 5
    BEGIN
        PRINT CONCAT(@contador,'_',@contador2)
        SET @contador2 = @contador2 + 1
    END

    SET @contador2 = 1
    SET @contador = @contador + 1
END
GO


/* ================= SP BASICO ================= */

CREATE PROCEDURE usp_saludo
AS
BEGIN
    PRINT 'Hola desde SQL'
END
GO

EXEC usp_saludo
GO


/* ================= SP FECHA ================= */

CREATE PROCEDURE usp_fecha_actual
AS
BEGIN
    PRINT 'Fecha actual: ' + CAST(GETDATE() AS VARCHAR(30))
END
GO

EXEC usp_fecha_actual
GO


/* ================= SP NOMBRE DB ================= */

CREATE PROCEDURE usp_nombreDB
AS
BEGIN
    SELECT DB_NAME() AS NombreDB
END
GO

EXEC usp_nombreDB
GO


/*=====================================================
 PARAMETROS EN STORED PROCEDURES
=====================================================*/

CREATE DATABASE bdstored
GO

USE bdstored
GO


CREATE OR ALTER PROC spu_saludar_persona
    @nombre VARCHAR(50)
AS
BEGIN
    PRINT 'Hola ' + @nombre
END
GO

EXEC spu_saludar_persona @nombre = 'Juan'
EXEC spu_saludar_persona @nombre = 'Maria'
GO


/*=====================================================
 CONSULTA DE CLIENTES
=====================================================*/

SELECT CustomerID, CompanyName, City, Country
INTO customers
FROM NORTHWND.dbo.Customers
GO


CREATE OR ALTER PROC spu_cliente_por_id
    @Id CHAR(10)
AS
BEGIN
    SELECT CustomerID AS Numero,
           CompanyName AS Cliente,
           City AS Ciudad,
           Country AS Pais
    FROM customers
    WHERE CustomerID = @Id
END
GO

EXEC spu_cliente_por_id @Id = 'ALFKI'
GO


/*=====================================================
 VALIDACION CON EXISTS
=====================================================*/

IF EXISTS (SELECT 1 FROM customers WHERE CustomerID = 'ANTON')
BEGIN
    PRINT 'Cliente existe'
END
ELSE
BEGIN
    PRINT 'Cliente no existe'
END
GO


/*=====================================================
 PARAMETRO CON VALIDACION
=====================================================*/

CREATE OR ALTER PROC spu_cliente_validado
    @Id CHAR(10)
AS
BEGIN
    IF LEN(@Id) > 5
    BEGIN
        RAISERROR('El id es muy largo',16,1)
        RETURN
    END

    IF EXISTS (SELECT 1 FROM customers WHERE CustomerID = @Id)
    BEGIN
        SELECT * FROM customers WHERE CustomerID = @Id
    END
    ELSE
        PRINT 'No existe'
END
GO


/*=====================================================
 PARAMETROS OUTPUT
=====================================================*/

CREATE OR ALTER PROC spu_sumar
    @a INT,
    @b INT,
    @resultado INT OUTPUT
AS
BEGIN
    SET @resultado = @a + @b
END
GO

DECLARE @res INT
EXEC spu_sumar @a = 5, @b = 10, @resultado = @res OUTPUT

SELECT @res AS Resultado
GO


/*=====================================================
 CRUD CON STORE PROCEDURE
=====================================================*/

CREATE TABLE Products(
    id INT IDENTITY,
    nombre VARCHAR(50),
    precio DECIMAL(10,2)
)
GO


-- INSERT
CREATE OR ALTER PROC usp_insertar_producto
    @nombre VARCHAR(50),
    @precio DECIMAL(10,2)
AS
BEGIN
    INSERT INTO Products(nombre,precio)
    VALUES(@nombre,@precio)
END
GO


-- UPDATE
CREATE OR ALTER PROC usp_actualizar_precio
    @id INT,
    @precio DECIMAL(10,2)
AS
BEGIN
    IF EXISTS(SELECT 1 FROM Products WHERE id = @id)
    BEGIN
        UPDATE Products
        SET precio = @precio
        WHERE id = @id
    END
    ELSE
        PRINT 'No existe el producto'
END
GO


-- DELETE
CREATE OR ALTER PROC usp_eliminar_producto
    @id INT
AS
BEGIN
    DELETE FROM Products WHERE id = @id
END
GO


/*=====================================================
 MANEJO DE ERRORES
=====================================================*/

BEGIN TRY
    SELECT 10/0
END TRY
BEGIN CATCH
    PRINT 'Ocurrio un error'
    PRINT ERROR_MESSAGE()
END CATCH
GO
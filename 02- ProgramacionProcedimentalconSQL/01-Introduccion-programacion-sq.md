/================== Variables =========================/ 

DECLARE @Edad INT
SET @Edad = 42

SELECT @Edad AS Edad

PRINT CONCAT('La edad es: ', @Edad)


/* ================= Ejercicios con Variables =======================*/
/*
  1. Declarar una variable precio
  2. Asignarle el valor de 150
  3. Calcular el iva del 16%
  4. Mostrar el total
*/

DECLARE @Precio MONEY = 150  -- valor inicial
DECLARE @total MONEY

SET @total = @Precio * 1.16

SELECT @total AS Total


/* ================= IF / ELSE =======================*/

DECLARE @edad2 INT
SET @edad2 = 18

IF @edad2 >= 18
BEGIN
    PRINT 'Es mayor de edad'
    PRINT 'Puede pasar'
END
ELSE
BEGIN
    PRINT 'Es menor de edad'
END


/* ================= EJERCICIO IF / ELSE =======================*/
/*
   1. Crear una variable calificación 
   2. Evaluar si es mayor a 70 imprimir "Aprobado", sino "Reprobado"
*/

DECLARE @calificacion INT
SET @calificacion = 75

IF @calificacion >= 70
BEGIN
    PRINT 'Aprobado'
END
ELSE
BEGIN
    PRINT 'Reprobado'
END


/* ================= CICLO WHILE =======================*/

DECLARE @contador INT
SET @contador = 1

WHILE @contador <= 5
BEGIN
    PRINT CONCAT('Numero: ', @contador)
    SET @contador = @contador + 1
END
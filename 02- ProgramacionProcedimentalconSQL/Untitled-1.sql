

BEGIN 
    SET @total = {
            FROM
            INNER JOIN Orders AS o 
            ON o.OrderID = od.OrderID
            WHERE 

    }
    SET @comision =
        CASE 
            WHEN @total >= 19000 THEN 5000
            WHEN @total >= 15000 THEN 2000
            WHEN @total >= 10000 THEN 1000
            ELSE 500
        END;
       
    END;
GO


## STORED PROCEDURES CON INSERT UPDATE Y DELETE

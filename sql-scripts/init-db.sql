CREATE DATABASE hanhchinhcong;




DECLARE my_cursor CURSOR FOR
SELECT column_name FROM table_name

OPEN my_cursor

FETCH NEXT FROM my_cursor INTO @variable

WHILE @@FETCH_STATUS = 0
BEGIN
    -- Thực hiện các thao tác
    FETCH NEXT FROM my_cursor INTO @variable
END

CLOSE my_cursor
DEALLOCATE my_cursor
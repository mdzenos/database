#!/bin/bash

# Bắt đầu SQL Server ở chế độ nền
/opt/mssql/bin/sqlservr &

echo "Đang chờ SQL Server khởi động..."

# Lặp lại để kiểm tra xem SQL Server đã sẵn sàng nhận kết nối chưa
until /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$SA_PASSWORD" -C -Q "SELECT 1" &> /dev/null
do
    echo "SQL Server chưa sẵn sàng. Đang chờ thêm..."
    sleep 5
done

echo "SQL Server đã sẵn sàng. Bắt đầu chạy script khởi tạo CSDL."

# Chạy script khởi tạo CSDL với -C
/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$SA_PASSWORD" -i /docker-entrypoint-initdb.d/init_sqlserver.sql -C

echo "Script khởi tạo CSDL đã hoàn tất."

# Giữ container chạy
wait

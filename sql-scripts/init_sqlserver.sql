-- init_sqlserver.sql
-- SET IDENTITY_INSERT BuuCuc ON;
-- SET IDENTITY_INSERT BuuCuc OFF;

-- Create Database1 if it does not exist
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'hanhchinhcong')
BEGIN
    CREATE DATABASE hanhchinhcong COLLATE Latin1_General_100_CI_AS_SC_UTF8;
END
GO

-- Create Database2 if it does not exist
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'hanhchinhcongbaocao')
BEGIN
    CREATE DATABASE hanhchinhcongbaocao COLLATE Latin1_General_100_CI_AS_SC_UTF8;
END

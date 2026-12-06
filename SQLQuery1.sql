create database Retail_360;

use Retail_360;

select name from sys.databases where name='Retail_360';

select top 10 * from Retail

select count(*) as totala_rows from Retail

select column_name,data_type,is_nullable from INFORMATION_SCHEMA.COLUMNS where TABLE_NAME='Retail' order by ORDINAL_POSITION;

select min(InvoiceDate) as first_transaction,max(InvoiceDate) as last_transaction from Retail


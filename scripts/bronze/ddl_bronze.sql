
/*
===================================================================
DDL Script: Create Bronze Tables
===================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping
    existing tables if they already exist.
    Run this script to re-define the DDL structure of 'bronze' Tables
===================================================================
*/


use DataWarehouse ;
IF OBJECT_ID (' Bronze.cust_info' ,'U' )is not null
drop table Bronze.cust_info ;
go
create table Bronze.cust_info (
	cust_id int ,
	cst_key nvarchar(50),
	cst_firstname nvarchar(50),
	cst_lastname nvarchar(50),
	cst_marital_status nvarchar(50),
	cst_gndr nvarchar (10) ,
	cst_create_date date 
) ;
go
IF OBJECT_ID ('Bronze.prd_info ' ,'U' )is not null
drop table Bronze.prd_info  ;
create table Bronze.prd_info (
	prd_id int ,
	prd_key nvarchar(50),
	prd_nm nvarchar(50),
	prd_cost int,
	prd_line nvarchar(10),
	prd_start_dt date ,
	prd_end_dt date 
) ;
go
 IF OBJECT_ID ('Bronze.sales_details ' ,'U' )is not null
drop table Bronze.sales_details ;
create table Bronze.sales_details (
	sls_ord_num nvarchar (50) ,
	sls_prd_key nvarchar(50),
	sls_cust_id int,
	sls_order_dt int,
	sls_ship_dt int,
	sls_due_dt int ,
	sls_sales int ,
	sls_quantity int ,
	sls_price int 
) ;
go
IF OBJECT_ID ('bronze.CUST_AZ12 ' ,'U' )is not null
drop table bronze.CUST_AZ12;
create table bronze.CUST_AZ12(
	 CID nvarchar(50),
	 BDATE DATE ,
	 GEN NVARCHAR (50)
); 
GO
IF OBJECT_ID ('bronze.LOC_A101 ' ,'U' )is not null
drop table bronze.LOC_A101;
CREATE TABLE bronze.LOC_A101 (
	CID nvarchar (50) ,
	CNTRY nvarchar (50)
);
go
IF OBJECT_ID ('bronze.PX_CAT_G1V2 ' ,'U' )is not null
drop table bronze.PX_CAT_G1V2;
create table bronze.PX_CAT_G1V2(
ID NVARCHAR (50) ,
CAT NVARCHAR (50) ,
SUBCAT NVARCHAR (50 ),
MAINTENANCE NVARCHAR  (50) 
);
GO

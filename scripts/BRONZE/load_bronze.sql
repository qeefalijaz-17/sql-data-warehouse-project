/*
======================================================
STORED PROCEDURE: LOAD BRONZE LAYER
======================================================
Script Purpose:
	This Script loads data into the bronze schema from external csv
	files.
	It truncates the tables before loading data and uses bulk load
	to load data from csv files to bronze tables.

Usage:
	EXEC bronze.load_bronze
======================================================
*/



CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
		DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		
		SET @batch_start_time = GETDATE();	
		PRINT '==================================================';
		PRINT 'LOADING BRONZE LAYER';
		PRINT '==================================================';
	
		PRINT '--------------------------------------------------';
		PRINT 'LOADING CRM TABLES';		
		PRINT '--------------------------------------------------';
	
		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING TABLE: Bronze.crm_cust_info';
			TRUNCATE TABLE Bronze.crm_cust_info;
	
		PRINT '>> INSERTING INTO TABLE: Bronze.crm_cust_info';
				BULK INSERT Bronze.crm_cust_info
				FROM 'C:\Users\Qeefal Ijaz Aslam\Downloads\SQL Course\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
				WITH
				(
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					TABLOCK
				);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:' + cast(DATEDIFF(second,@start_time,@end_time) as nvarchar) + ' seconds';
		PRINT '-----------------' 

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING TABLE: Bronze.crm_prd_info';
			TRUNCATE TABLE Bronze.crm_prd_info;

		PRINT '>> INSERTING INTO TABLE: Bronze.crm_prd_info';
				BULK INSERT Bronze.crm_prd_info
				FROM 'C:\Users\Qeefal Ijaz Aslam\Downloads\SQL Course\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
				WITH
				(
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					TABLOCK
				);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:' + cast(DATEDIFF(second,@start_time,@end_time) as nvarchar) + ' seconds';
		PRINT '-----------------'

		SET @start_time = GETDATE();	
		PRINT '>> TRUNCATING TABLE: Bronze.crm_sales_details';
			TRUNCATE TABLE Bronze.crm_sales_details;

		PRINT '>> INSERTING INTO TABLE: Bronze.crm_sales_details';
				BULK INSERT Bronze.crm_sales_details
				FROM 'C:\Users\Qeefal Ijaz Aslam\Downloads\SQL Course\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
				WITH
				(
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					TABLOCK
				);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:' + cast(DATEDIFF(second,@start_time,@end_time) as nvarchar) + ' seconds';
		PRINT '-----------------'

		PRINT '--------------------------------------------------';
		PRINT 'LOADING ERP TABLES';
		PRINT '--------------------------------------------------';	

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING TABLE: Bronze.erp_CUST_AZ12';
			TRUNCATE TABLE Bronze.erp_CUST_AZ12;
	
		PRINT '>> INSERTING INTO TABLE: Bronze.erp_CUST_AZ12';
				BULK INSERT Bronze.erp_CUST_AZ12
				FROM 'C:\Users\Qeefal Ijaz Aslam\Downloads\SQL Course\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\CUST_AZ12.csv'
				WITH
				(
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					TABLOCK
				);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:' + cast(DATEDIFF(second,@start_time,@end_time) as nvarchar) + ' seconds';
		PRINT '-----------------'

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING TABLE: Bronze.erp_LOC_A101';
			TRUNCATE TABLE Bronze.erp_LOC_A101;

		PRINT '>> INSERTING INTO TABLE: Bronze.erp_LOC_A101';
				BULK INSERT Bronze.erp_LOC_A101
				FROM 'C:\Users\Qeefal Ijaz Aslam\Downloads\SQL Course\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\LOC_A101.csv'
				WITH
				(
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					TABLOCK
				);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:' + cast(DATEDIFF(second,@start_time,@end_time) as nvarchar) + ' seconds';
		PRINT '-----------------'

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING TABLE: Bronze.erp_PX_CAT_G1V2';
			TRUNCATE TABLE Bronze.erp_PX_CAT_G1V2;

		PRINT '>> INSERTING INTO TABLE: Bronze.erp_PX_CAT_G1V2';
				BULK INSERT Bronze.erp_PX_CAT_G1V2
				FROM 'C:\Users\Qeefal Ijaz Aslam\Downloads\SQL Course\sql-data-warehouse-project-main\sql-data-warehouse-project-main\01_datasets\source_erp\PX_CAT_G1V2.csv'
				WITH
				(
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					TABLOCK
				);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:' + cast(DATEDIFF(second,@start_time,@end_time) as nvarchar) + ' seconds';
		PRINT '-----------------'

		SET @batch_end_time = GETDATE();
		PRINT '========================================';
		PRINT 'LOADING BRONZE LAYER COMPLETED';
		PRINT 'TOTAL LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '========================================';

	END TRY
	BEGIN CATCH
		PRINT '========================================='
		PRINT 'ERROR OCCURED WHILE LOADING BRONZE LAYER'
		PRINT 'ERROR MESSAGE' + ERROR_MESSAGE()
		PRINT 'ERROR MESSAGE' + CAST(ERROR_NUMBER() AS NVARCHAR)
		PRINT 'ERROR MESSAGE' + CAST(ERROR_STATE() AS NVARCHAR)
		PRINT '========================================='
	END CATCH
END

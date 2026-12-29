### 1. Database Initialization

**Script:** `init_database.sql`

**Purpose:**

This script initializes the Modern Data Warehouse environment in Microsoft SQL Server.

It performs the following operations:

1. **Connects to the master database:** Uses the SQL Server system database to manage database creation.
2. **Checks database existence:** Verifies whether a database named `DataWarehouse` already exists.
3. **Drops the existing database:** If it exists, switches it to single-user mode, terminates active connections, and deletes the existing database.
4. **Creates a new database:** Creates a fresh database named `DataWarehouse`.
5. **Creates database schemas:** Organizes the warehouse into three layers:
   - **Bronze:** Stores raw data ingested from source systems.
   - **Silver:** Stores cleaned, standardized, and transformed data.
   - **Gold:** Stores business-ready data for reporting and analytics.

**⚠️ WARNING — DATA LOSS**

This script drops the existing `DataWarehouse` database before recreating it.

- All existing tables, records, views, stored procedures, and other database objects will be permanently deleted.
- Active connections are terminated during the database reset.
- Do not execute this script if you need to preserve existing project data.
- Always ensure you have a backup before running this script.

**Execution:** Run this script in SQL Server Management Studio (SSMS) using an account with sufficient database permissions.


--Create Database 'DataWarehouse'

use master
GO
--Drop and recreate the datawarehouse database
IF EXISTS(select 1 from sys.databases where name='DataWarehouse')
begin
	alter database DataWarehouse set single_user with rollback immediate;
	drop database DataWarehouse;
End;
GO

CREATE DATABASE DataWarehouse;
GO
USE DataWarehouse;
GO

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO

  

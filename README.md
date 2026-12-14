# GRN Management System

An ASP.NET Web Forms (.NET Framework 4.8.1) and SQL Server application for managing **Goods Receipt Notes (GRN)**, suppliers/parties, and system users.

## Project Structure

```text
GRN_ManagementSystem/
├── GRN_database_queryes/
│   ├── GRN_ManagementSystem.sql          # Database schema, indexes, and sample seed data
│   └── Stored Procedures/                # SQL Server stored procedures
│       ├── sp_GetFullGRNDetailsByID.sql
│       ├── sp_GRNList.sql
│       ├── sp_GRNOperations.sql
│       ├── sp_InsertGRN.sql
│       ├── sp_Login.sql
│       ├── sp_Parties.sql
│       └── sp_Users.sql
└── GRN_ManagementSystem/
    ├── GRN_ManagementSystem.sln
    └── GRN_ManagementSystem/             # ASP.NET Web Forms project
        ├── Login.aspx                    # Role-based user login
        ├── Dashboard.aspx                # Overview dashboard
        ├── CrudGRN.aspx                  # Create / manage GRN headers and line items
        ├── EditGRN.aspx                  # Edit existing GRNs and items
        ├── ViewGRN.aspx                  # List all GRNs
        ├── GRNDetails.aspx               # Detailed GRN view
        ├── Parties.aspx                  # Supplier / party management
        ├── Users.aspx                    # User management (Admin / Employee)
        ├── Web.config                    # Database connection string & runtime config
        └── assets/                       # UI theme, DataTables, icons, and fonts
```

## Prerequisites

* Windows with **Visual Studio** (2017 or later) and **.NET Framework 4.8.1** targeting pack
* **SQL Server / SQL Server Express**

## Setup

1. **Create the Database**
   * Open SQL Server Management Studio (SSMS) and run `GRN_database_queryes/GRN_ManagementSystem.sql`.
   * Run every script inside `GRN_database_queryes/Stored Procedures/` against the `GRN_ManagementSystem` database.

2. **Configure the Connection String**
   * Update the `cs` connection string in `GRN_ManagementSystem/GRN_ManagementSystem/Web.config` to match your SQL Server instance:
     ```xml
     <connectionStrings>
       <add name="cs"
            connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=GRN_ManagementSystem;Integrated Security=True"
            providerName="System.Data.SqlClient"/>
     </connectionStrings>
     ```

3. **Restore NuGet Packages & Run**
   * Open `GRN_ManagementSystem/GRN_ManagementSystem.sln` in Visual Studio.
   * Restore NuGet packages (`packages.config`) and build the solution, then run with IIS Express.
   * Default sample accounts from the seed script:
     * **Admin:** `admin` / `admin`
     * **Employee:** `Employee` / `Employee`

# GRN Management System

![.NET Framework](https://img.shields.io/badge/.NET%20Framework-4.8.1-512BD4?logo=dotnet&logoColor=white)
![ASP.NET Web Forms](https://img.shields.io/badge/ASP.NET-Web%20Forms-0078D4?logo=dotnet&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-Stored%20Procedures-CC2927?logo=microsoftsqlserver&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Frontend-Bootstrap%20%26%20DataTables-7952B3?logo=bootstrap&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)

A web-based **Goods Receipt Note (GRN) Management System** built with **ASP.NET Web Forms (C#, .NET Framework 4.8.1)** and **Microsoft SQL Server**. It streamlines recording incoming goods from suppliers/vendors, calculating line-item totals automatically, tracking GRN records, and managing users with role-based access control.

---

## Features

* **Role-Based Authentication (`Login.aspx`)**
  * Session-based login supporting `Admin` and `Employee` roles via `sp_Login`.
* **Overview Dashboard (`Dashboard.aspx`)**
  * Displays live summary counts for **Users**, **Parties**, and **GRNs**.
* **User Management (`Users.aspx` — Admin Only)**
  * Add, view, and update user accounts and roles (`Admin` / `Employee`) via `sp_Users`.
* **Supplier / Party Management (`Parties.aspx`)**
  * Add, list, and edit vendor/supplier details (`PartyName`, `PartyAddress`) via `sp_Parties`.
* **Create GRN (`CrudGRN.aspx`)**
  * Select a party, enter reference details and delivery address, dynamically add/remove item rows, auto-calculate `Amount = Quantity × Rate` and grand total, and save header + items inside a SQL transaction (`sp_InsertGRN`).
* **View & Export GRNs (`ViewGRN.aspx`, `GRNDetails.aspx`)**
  * Searchable, sortable DataTables listing with export support (CSV, Excel, PDF, Print) and full drill-down header + line-items view (`sp_GetFullGRNDetailsByID`).
* **Edit GRN (`EditGRN.aspx`)**
  * Edit form and `sp_GRNOperations` stored procedure support for updating GRN headers and items.

---

## Role Permissions

| Module / Page | Admin | Employee |
| :--- | :---: | :---: |
| `Dashboard.aspx` — Overview counts | Yes | Yes |
| `Users.aspx` — Add & edit users | Yes | No |
| `Parties.aspx` — Add & edit suppliers/vendors | Yes | Yes |
| `CrudGRN.aspx` — Create GRN & line items | Yes | Yes |
| `ViewGRN.aspx` — List & export GRNs | Yes | Yes |
| `GRNDetails.aspx` — View full GRN breakdown | Yes | Yes |

---

## Database Schema

The database uses four relational tables with foreign keys, indexes, and a persisted computed column (`GRNItems.Amount`):

```mermaid
erDiagram
    Users ||--o{ GRNMaster : "CreatedBy"
    Parties ||--o{ GRNMaster : "PartyID"
    GRNMaster ||--|{ GRNItems : "GRNID (CASCADE)"

    Users {
        int UserID PK
        nvarchar UserName UK
        nvarchar AuthPassword
        nvarchar AuthRole
        datetime CreatedDate
    }

    Parties {
        int PartyID PK
        nvarchar PartyName
        nvarchar PartyAddress
    }

    GRNMaster {
        int GRNID PK
        int PartyID FK
        date GRNDate
        nvarchar ReferenceNumber
        date ReferenceDate
        nvarchar Address
        nvarchar Remarks
        int CreatedBy FK
        datetime CreatedDate
    }

    GRNItems {
        int GRNItemID PK
        int GRNID FK
        nvarchar ItemName
        decimal Quantity
        decimal Rate
        decimal Amount "Computed: Quantity * Rate"
    }
```

### Stored Procedures

| Procedure | Purpose |
| :--- | :--- |
| `sp_Login` | Authenticates user credentials and role |
| `sp_Users` | `SELECT`, `GETBYID`, `INSERT`, `UPDATE` for `Users` |
| `sp_Parties` | `SELECT`, `GETBYID`, `INSERT`, `UPDATE` for `Parties` |
| `sp_InsertGRN` | Inserts `GRNMaster` header and `GRNItems` rows |
| `sp_GRNList` | Returns joined GRN list with party and creator names |
| `sp_GetFullGRNDetailsByID` | Returns GRN header + line items for a given `GRNID` |
| `sp_GRNOperations` | Supports `INSERT_GRN_MASTER`, `UPDATE_GRN_MASTER`, `INSERT_GRN_ITEM` |

---

## Screenshots & Demo Video

> Add your captured screenshots to [`docs/images/`](docs/images/) and your subtitled demo clip to [`docs/media/`](docs/media/) (see [`docs/README.md`](docs/README.md) and [`docs/media/demo-subtitles-template.srt`](docs/media/demo-subtitles-template.srt)). Once added, uncomment the section below:

<!--
### Demo Walkthrough
![GRN Management System Demo](docs/media/demo.gif)

### Screenshots
| Login | Dashboard |
| :---: | :---: |
| ![Login](docs/images/login.png) | ![Dashboard](docs/images/dashboard.png) |

| Add GRN | View GRNs & Details |
| :---: | :---: |
| ![Add GRN](docs/images/add-grn.png) | ![GRN Details](docs/images/grn-details.png) |
-->

---

## Project Structure

```text
GRN_ManagementSystem/
├── docs/
│   ├── README.md                         # Instructions for adding screenshots & demo video
│   └── media/
│       └── demo-subtitles-template.srt   # Starter subtitle file for demo recording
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
├── GRN_ManagementSystem/
│   ├── GRN_ManagementSystem.sln
│   └── GRN_ManagementSystem/             # ASP.NET Web Forms project
│       ├── Login.aspx
│       ├── Dashboard.aspx
│       ├── CrudGRN.aspx
│       ├── EditGRN.aspx
│       ├── ViewGRN.aspx
│       ├── GRNDetails.aspx
│       ├── Parties.aspx
│       ├── Users.aspx
│       ├── GRN.Master
│       ├── Web.config
│       ├── packages.config
│       └── assets/                       # UI theme, DataTables, icons, and fonts
├── LICENSE
└── README.md
```

---

## Prerequisites

* Windows with **Visual Studio** (2017 or later) and **.NET Framework 4.8.1** targeting pack
* **SQL Server / SQL Server Express** and **SSMS**

---

## Setup & Installation

1. **Create the Database**
   * Open SQL Server Management Studio (SSMS) and execute `GRN_database_queryes/GRN_ManagementSystem.sql`.
   * Execute every `.sql` file in `GRN_database_queryes/Stored Procedures/` against the `GRN_ManagementSystem` database.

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
   * Restore NuGet packages (`packages.config`), build the solution, and launch with **IIS Express**.

4. **Default Sample Accounts** *(from seed script)*
   * **Admin:** `admin` / `admin`
   * **Employee:** `Employee` / `Employee`

> **Security Note:** The sample implementation stores and compares passwords in plain text (`sp_Login`). Before deploying to production, replace plaintext password storage with salted password hashing and parameterized/hardened authentication.

---

## License

This project is licensed under the [MIT License](LICENSE).

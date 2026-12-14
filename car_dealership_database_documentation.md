# Car Dealership Company — Database Schema Documentation

## Overview
This database (`Car_Dealership_Company`) models the sales operations of a dealership selling **new cars only**. Because only new vehicles are sold, each car is linked to at most one invoice (`1:1`), while customers, salespersons, and stores can participate in multiple invoices (`1:N`), and salespersons are linked to stores via a junction table (`M:N`).

---

## Entities & Attributes

### 1. `Cars`
Stores details of each new vehicle in inventory/sold.
* **`Car_ID`** (`INT`, **Primary Key**): Unique identifier for each car.
* **`VIN`** (`VARCHAR(17)`, `UNIQUE`, `NOT NULL`): Vehicle Identification Number.
* **`Manufacturer`** (`VARCHAR(255)`, `NOT NULL`): Car brand/manufacturer (e.g., Honda, Toyota).
* **`Model`** (`VARCHAR(255)`, `NOT NULL`): Vehicle model name.
* **`Year`** (`INT`): Manufacturing year.
* **`Color`** (`VARCHAR(255)`): Exterior color of the car.

### 2. `Customers`
Stores contact and address information for buyers.
* **`Customer_ID`** (`INT`, **Primary Key**): Unique identifier for each customer.
* **`Name`** (`VARCHAR(255)`, `NOT NULL`): Full name of the customer.
* **`Phone`** (`VARCHAR(50)`): Contact phone number.
* **`Email`** (`VARCHAR(255)`): Email address.
* **`Address`** (`VARCHAR(255)`): Street address.
* **`City`** (`VARCHAR(100)`): City of residence.
* **`State_Province`** (`VARCHAR(100)`): State or province.
* **`Country`** (`VARCHAR(100)`): Country.
* **`Zip_Postal_Code`** (`VARCHAR(30)`): Postal/ZIP code.

### 3. `Salespersons`
Stores information about dealership sales staff.
* **`Staff_ID`** (`INT`, **Primary Key**): Unique identifier for each salesperson.
* **`Name`** (`VARCHAR(255)`, `NOT NULL`): Full name of the salesperson.

### 4. `Stores`
Stores information about dealership store locations.
* **`Store_ID`** (`INT`, **Primary Key**): Unique identifier for each store.
* **`Name`** (`VARCHAR(255)`, `NOT NULL`): Name of the store/branch.

### 5. `Staff_Stores` *(Junction Table)*
Associates salespersons with the stores where they work.
* **`Staff_ID`** (`INT`, **Composite Primary Key**, **Foreign Key** $\rightarrow$ `Salespersons.Staff_ID`): References the salesperson.
* **`Store_ID`** (`INT`, **Composite Primary Key**, **Foreign Key** $\rightarrow$ `Stores.Store_ID`): References the store.

### 6. `Invoices`
Records each new car sale transaction.
* **`Invoice_ID`** (`INT`, **Primary Key**): Unique identifier for each invoice.
* **`Invoice_Number`** (`VARCHAR(100)`, `UNIQUE`, `NOT NULL`): Business invoice reference number.
* **`Invoice_Date`** (`DATE`, `NOT NULL`): Date the invoice was issued.
* **`Car_ID`** (`INT`, `UNIQUE`, `NOT NULL`, **Foreign Key** $\rightarrow$ `Cars.Car_ID`): Vehicle sold on this invoice (`UNIQUE` enforces one sale per new car).
* **`Customer_ID`** (`INT`, `NOT NULL`, **Foreign Key** $\rightarrow$ `Customers.Customer_ID`): Customer who purchased the car.
* **`Store_ID`** (`INT`, `NOT NULL`, **Foreign Key** $\rightarrow$ `Stores.Store_ID`): Store where the sale took place.
* **`Staff_ID`** (`INT`, `NOT NULL`, **Foreign Key** $\rightarrow$ `Salespersons.Staff_ID`): Salesperson who closed the sale.

---

## Relationships

| Relationship | Cardinality | Foreign Key Mapping | Business Rule |
| :--- | :--- | :--- | :--- |
| **`Cars` $\leftrightarrow$ `Invoices`** | **One-to-One (`1:1`)** | `Invoices.Car_ID` $\rightarrow$ `Cars.Car_ID` (`UNIQUE`) | Each new car is sold once and appears on at most one invoice; each invoice covers one car. |
| **`Customers` $\rightarrow$ `Invoices`** | **One-to-Many (`1:N`)** | `Invoices.Customer_ID` $\rightarrow$ `Customers.Customer_ID` | One customer can purchase multiple cars across many invoices; each invoice belongs to one customer. |
| **`Salespersons` $\rightarrow$ `Invoices`** | **One-to-Many (`1:N`)** | `Invoices.Staff_ID` $\rightarrow$ `Salespersons.Staff_ID` | One salesperson can issue many invoices; each invoice is handled by one salesperson. |
| **`Stores` $\rightarrow$ `Invoices`** | **One-to-Many (`1:N`)** | `Invoices.Store_ID` $\rightarrow$ `Stores.Store_ID` | One store can generate many invoices; each invoice is issued at one store. |
| **`Salespersons` $\leftrightarrow$ `Stores`** | **Many-to-Many (`M:N`)** via `Staff_Stores` | `Staff_Stores.Staff_ID` $\rightarrow$ `Salespersons.Staff_ID`<br>`Staff_Stores.Store_ID` $\rightarrow$ `Stores.Store_ID` | A salesperson can be assigned to multiple stores, and a store can have multiple salespersons. |
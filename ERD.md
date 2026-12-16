# ERD: lab_mysql (car dealership)

Image version: `ERD_diagram.pdf`

## Tables

### cars
| Column | Type | Constraints |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT, NOT NULL |
| vin | VARCHAR(17) | NOT NULL |
| manufacturer | VARCHAR(50) | NOT NULL |
| model | VARCHAR(50) | NOT NULL |
| year | YEAR | NOT NULL |
| color | VARCHAR(30) | optional |

### salespersons
| Column | Type | Constraints |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT, NOT NULL |
| staff_id | VARCHAR(20) | UNIQUE, NOT NULL |
| name | VARCHAR(100) | NOT NULL |
| store | VARCHAR(50) | NOT NULL |

### customers
| Column | Type | Constraints |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT, NOT NULL |
| customer_id | VARCHAR(20) | UNIQUE, NOT NULL |
| name | VARCHAR(100) | NOT NULL |
| phone_number | VARCHAR(20) | NOT NULL |
| email | VARCHAR(100) | optional |
| address | VARCHAR(100) | NOT NULL |
| city | VARCHAR(100) | NOT NULL |
| state_province | VARCHAR(100) | NOT NULL |
| country | VARCHAR(100) | NOT NULL |
| zip_code | VARCHAR(20) | NOT NULL |

### invoices
| Column | Type | Constraints |
|---|---|---|
| id | INT | PK, AUTO_INCREMENT, NOT NULL |
| invoice_number | VARCHAR(20) | UNIQUE, NOT NULL |
| invoice_date | DATE | NOT NULL |
| car_id | INT | FK → cars(id), UNIQUE, NOT NULL |
| customer_id | INT | FK → customers(id), NOT NULL |
| salesperson_id | INT | FK → salespersons(id), NOT NULL |

## Relationships

| Relationship | Cardinality | How it is built |
|---|---|---|
| cars → invoices | 1:1 | `invoices.car_id` is a UNIQUE FK: each car is sold once |
| customers → invoices | 1:N | `invoices.customer_id` FK: one customer can have many invoices |
| salespersons → invoices | 1:N | `invoices.salesperson_id` FK: one salesperson can make many sales |

## Design decisions

- Every table has its own auto-increment `id` as its primary key, kept separate from the business IDs (`staff_id`, `customer_id`), as the lab asks.
- `invoices` is the linking table: it holds the three foreign keys.
- `vin` is not UNIQUE, because the sample data contains a duplicated VIN.
- `staff_id` and `customer_id` are VARCHAR to keep leading zeros (e.g. `00001`).

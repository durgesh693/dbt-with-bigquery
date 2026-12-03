# E-Commerce Data Transformation Pipeline using dbt & Google BigQuery

## 1. Project Overview

This project demonstrates an end-to-end data transformation workflow using **Google BigQuery** as a cloud data warehouse and **dbt (Data Build Tool)** for SQL-based data transformation.

The project focuses on organizing raw e-commerce data into structured staging and analytical models while implementing data quality tests, incremental processing, snapshots, macros, and CSV-based seed loading.

## 2. Project Objectives

- Build a structured data transformation workflow using dbt.
- Integrate dbt with Google BigQuery.
- Develop staging and mart models.
- Implement reusable SQL logic using macros.
- Perform data quality testing.
- Implement incremental data loading.
- Track historical data changes using snapshots.
- Load reference data using dbt seeds.
- Understand model dependencies through dbt documentation and lineage.

## 3. Tech Stack

| Technology | Purpose |
|---|---|
| Python | Development environment |
| SQL | Data transformation |
| Google BigQuery | Cloud data warehouse |
| dbt Core | Data transformation and testing |
| Git | Version control |
| GitHub | Source code management |
| VS Code | Development environment |

## 4. Project Architecture

```text
Source Data
    |
    v
Google BigQuery
    |
    v
dbt Staging Models
    |
    v
Data Cleaning & Transformation
    |
    v
dbt Mart Models
    |
    v
Analytical Tables
    |
    v
Business Intelligence / Reporting
```

## 5. Data Warehouse Structure

The project uses the following BigQuery source tables:

| Table | Records |
|---|---:|
| dim_customers | 500 |
| dim_products | 500 |
| dim_date | 730 |
| fact_orders | 2,000 |

These tables are used as inputs for dbt transformations.

## 6. dbt Implementation

### Staging Models
Staging models organize source data into structured and reusable SQL models.

Examples:
- `stg_orders`
- `stg_customers`
- `stg_products`
- `stg_dates`

### Mart Models
Mart models prepare transformed data for analytical use.

Examples:
- `mart_sales`
- `mart_customer_summary`
- `mart_product_summary`

### Incremental Models
Incremental materialization processes new records without rebuilding the entire target table on every run.

### Snapshots
dbt snapshots implement Slowly Changing Dimension Type 2 (SCD Type 2) to preserve historical changes in selected source attributes.

### Macros
Reusable SQL logic is implemented using Jinja macros to reduce code duplication.

### Seeds
CSV reference data is loaded into BigQuery using the `dbt seed` command.

## 7. Data Quality & Testing

dbt tests are used to validate data quality and model reliability.

The project covers:
- Unique key validation
- Not-null validation
- Schema-level testing
- Custom SQL tests

## 8. Documentation & Lineage

dbt documentation provides information about models, columns, tests, and model dependencies.

Commands:

```bash
dbt docs generate
dbt docs serve
```

## 9. Project Structure

```text
ecommerce_dbt/
│
├── analyses/
├── macros/
├── models/
│   ├── staging/
│   └── marts/
├── seeds/
├── snapshots/
├── tests/
│
├── dbt_project.yml
├── README.md
├── .gitignore
└── requirements.txt
```

## 10. Setup & Execution

### Install Dependencies

```bash
pip install dbt-core dbt-bigquery
```

### Configure BigQuery Connection

Configure your dbt profile in:

```text
~/.dbt/profiles.yml
```

### Validate Connection

```bash
dbt debug
```

### Run Models

```bash
dbt run
```

### Execute Tests

```bash
dbt test
```

### Load Seeds

```bash
dbt seed
```

### Execute Snapshots

```bash
dbt snapshot
```

### Generate Documentation

```bash
dbt docs generate
dbt docs serve
```

## 11. Key Learnings

- Cloud data warehousing with Google BigQuery.
- SQL-based transformations using dbt.
- Staging and analytical data modeling.
- Incremental data processing.
- Historical data tracking using SCD Type 2.
- Reusable SQL with Jinja macros.
- Data quality testing and validation.
- dbt documentation and lineage.
- Git-based project version control.

## 12. Future Improvements

- Automate dbt execution using Apache Airflow.
- Integrate automated data ingestion pipelines.
- Implement CI/CD workflows.
- Connect analytical models to Power BI dashboards.

---

**Project Status:** dbt and BigQuery implementation in progress.

**Author:** Durgesh Maurya
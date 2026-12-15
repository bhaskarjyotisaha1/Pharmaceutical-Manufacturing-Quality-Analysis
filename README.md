
### Entity Relationship Diagram (ERD)

This diagram shows how the four tables are connected through primary keys and foreign keys.

```mermaid
erDiagram
    PRODUCT_MASTER ||--o{ BATCH_DETAILS : has
    BATCH_DETAILS ||--o{ REJECTION_LOG : has
    BATCH_DETAILS ||--o{ QUALITY_INSPECTION : has

    PRODUCT_MASTER {
        VARCHAR product_id PK
        VARCHAR product_name
    }

    BATCH_DETAILS {
        VARCHAR batch_id PK
        VARCHAR product_id FK
        DATE batch_date
        VARCHAR batch_status
    }

    REJECTION_LOG {
        VARCHAR rejection_id PK
        VARCHAR batch_id FK
        INT rejected_quantity
    }

    QUALITY_INSPECTION {
        VARCHAR inspection_id PK
        VARCHAR batch_id FK
        VARCHAR inspection_result
    }
```

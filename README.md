
### Entity Relationship Diagram (ERD)

The following diagram illustrates the database structure,
primary keys, foreign keys, and relationships between
the four tables.

```mermaid
PASTE THE MERMAID DIAGRAM HERE
<img width="1376" height="2504" alt="mermaid-diagram" src="https://github.com/user-attachments/assets/70abd449-c772-498a-841b-4ec3ef47e277" />

## 3. Understanding the relationships

<box border radius="lg" padding={3} gap={3}>
  <box gap={1} align="center">
    <badge color="info">Parent table</badge>
    **PRODUCT_MASTER**
    <text color="secondary" size="xs">One product can have multiple batches</text>
  </box>
  <box align="center" gap={1}>
    <icon name="arrow-down" color="secondary" size="xl"/>
    <text color="secondary" size="xs">product_id</text>
  </box>
  <box gap={1} align="center">
    <badge color="success">Main transaction table</badge>
    **BATCH_DETAILS**
    <text color="secondary" size="xs">Connects products with manufacturing records</text>
  </box>
  <grid columns={2} gap={2}>
    <grid-item>
      <box align="center" gap={1}>
        <icon name="arrow-down" color="secondary" size="xl"/>
        <text color="secondary" size="xs">batch_id</text>
        **REJECTION_LOG**
        <text color="secondary" size="xs">Multiple rejection records per batch</text>
      </box>
    </grid-item>
    <grid-item>
      <box align="center" gap={1}>
        <icon name="arrow-down" color="secondary" size="xl"/>
        <text color="secondary" size="xs">batch_id</text>
        **QUALITY_INSPECTION**
        <text color="secondary" size="xs">Multiple inspections per batch</text>
      </box>
    </grid-item>
  </grid>
</box>

**My recommendation:** Keep this ER diagram in your README. It makes your project look more complete and demonstrates that you understand relational database design, not just SQL queries.

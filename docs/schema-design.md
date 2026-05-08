# E-Commerce Schema Design

This project starts with four core tables:

- `users`: customer and admin accounts.
- `products`: sellable inventory.
- `orders`: one purchase placed by one user.
- `order_items`: the products and quantities inside an order.

## Relationship Model

```mermaid
erDiagram
    users ||--o{ orders : places
    orders ||--|{ order_items : contains
    products ||--o{ order_items : appears_in
```

## Design Notes

- Primary keys use UUIDs via PostgreSQL `gen_random_uuid()`.
- Prices use `NUMERIC(12, 2)` instead of floating point types.
- `order_items.product_name` and `order_items.unit_price` snapshot product data at purchase time. This preserves historical orders if the product name or price changes later.
- `orders.total` is stored because real systems usually need an auditable charged amount. The backend should calculate it inside a transaction when the order is created.
- Product deletion is restricted when order history references it. Use `is_active = false` to hide discontinued products.
- `order_items` are deleted when an order is deleted because they have no meaning without the parent order.

## Recommended Order Creation Transaction

1. Start a database transaction.
2. Load the user.
3. Load each requested product row and lock it for update.
4. Check each product is active and has enough stock.
5. Insert the `orders` row.
6. Insert `order_items` using snapshot names and prices.
7. Decrease product stock quantities.
8. Update the order totals.
9. Commit.

In EF Core, this should be implemented with `Database.BeginTransactionAsync()` and optimistic/concurrency checks around product inventory.

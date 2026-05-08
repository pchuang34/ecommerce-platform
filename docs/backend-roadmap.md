# ASP.NET Core Backend Roadmap

## Project Shape

Use a small layered API while learning:

- `Api`: controllers, request/response DTOs, dependency injection, auth wiring.
- `Application`: use cases such as creating orders and managing products.
- `Domain`: entities and business rules.
- `Infrastructure`: EF Core `DbContext`, entity configurations, repositories if needed.

For a first version, it is also fine to keep this in one ASP.NET Core Web API project and organize by folders. Split into projects after the concepts feel solid.

## First Endpoints

- `GET /api/products`: list active products.
- `GET /api/products/{id}`: view one product.
- `POST /api/products`: create product, admin later.
- `POST /api/orders`: create an order transactionally.
- `GET /api/orders/{id}`: view an order with items.
- `GET /api/users/{id}/orders`: list a user's orders.

## EF Core Entities

Start with these entities:

- `User`
- `Product`
- `Order`
- `OrderItem`

Use Fluent API configurations for table names, decimal precision, relationships, check constraints, and indexes. That keeps database rules visible in code and avoids overloading entity classes with mapping details.

## Order Transaction

`POST /api/orders` is the most important learning endpoint. It should:

1. Start a transaction.
2. Load products for the requested item IDs.
3. Validate active status and inventory.
4. Create the order and order items.
5. Copy product name and price into each order item.
6. Decrease product inventory.
7. Calculate subtotal, tax, shipping, and total.
8. Save changes and commit.

## Suggested Build Sequence

1. Install and verify the .NET SDK with `dotnet --version`.
2. Create the Web API project and solution.
3. Add EF Core PostgreSQL packages.
4. Add connection string configuration through user secrets or environment variables.
5. Model the four entities.
6. Create the first EF Core migration.
7. Implement product read endpoints.
8. Implement order creation with a transaction.
9. Add basic validation and integration tests.

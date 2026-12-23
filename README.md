# Retail Business Data Analysis (MySQL)

An end-to-end MySQL project analyzing retail sales, profitability, customer spending, and order fulfillment using a relational database (`retail_business_db`).

---

## 🛠 Tech Stack
- **Database:** MySQL (MySQL Workbench)
- **Concepts:** Schema Design, Foreign Keys, Joins, Subqueries, Window Functions

---

## 🗂 Database Tables

| Table | Purpose |
| :--- | :--- |
| `customers` | Customer info & location (10 records) |
| `products` | Product catalog, price & cost (10 products) |
| `orders` | Order dates & status (15 orders) |
| `order_items` | Line-item quantities & unit prices |

---

## 📊 Key Queries Covered (15 Queries)

- **Revenue & Orders:** Total revenue, total orders, average order value (AOV)
- **Products:** Top 5 best-sellers, profit analysis, low-profit products
- **Categories:** Revenue by category & percentage contribution
- **Customers:** Top 5 high-value customers & purchase frequency
- **Trends & Geography:** Monthly sales trend & city-wise revenue
- **Summary:** Final executive KPI rollup & order status breakdown

---

## ▶️ How to Run
1. Open `SQL_Business_Analysis_Project.sql` in **MySQL Workbench**.
2. Run the full script—it creates the database, loads sample data, and executes all 15 queries.

---

## 📁 Files
- `SQL_Business_Analysis_Project.sql` — Schema, data & analysis queries
- `README.md` — Project overview

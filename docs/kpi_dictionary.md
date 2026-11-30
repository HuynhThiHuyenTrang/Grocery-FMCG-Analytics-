# Project 1 – KPI Dictionary

Tài liệu định nghĩa các chỉ số (KPIs) và derived metrics được sử dụng thống nhất trong **SQL Server** (`sql/`) và **Power BI** (`dashboard/`).

> **Quy tắc lọc chung**: Chỉ tính trên các giao dịch có `SalesDate IS NOT NULL` (`6,690,599` / `6,758,125` bản ghi).

---

## 1. Core Sales & Revenue KPIs

| KPI / Metric | Business Definition | Formula (SQL / Business) | DAX Measure (`sales`) | Caveats |
|---|---|---|---|---|
| **Derived Revenue** | Doanh thu thuần ước tính sau chiết khấu | `SUM(Price * Quantity * (1 - Discount))` | `Revenue` | `TotalPrice = 0` toàn bộ dataset nên không dùng trực tiếp |
| **Gross Sales** | Tổng giá trị bán trước chiết khấu | `SUM(Price * Quantity)` | `Gross Sales` | — |
| **Discount Amount** | Tổng giá trị chiết khấu ước tính | `SUM(Price * Quantity * Discount)` | `Discount Amount` | Ý nghĩa nghiệp vụ chính thức của `Discount` chưa được xác nhận |
| **Units Sold** | Tổng số lượng sản phẩm bán ra | `SUM(Quantity)` | `Units Sold` | — |
| **Transaction Count** | Tổng số giao dịch hợp lệ | `COUNT(*)` | `Transaction Count` | Grain: `1 row = 1 transaction` |
| **AOV (Average Order Value)** | Giá trị doanh thu trung bình trên mỗi giao dịch | `Derived Revenue / Transaction Count` | `AOV` | — |

---

## 2. Category & Product KPIs

| KPI / Metric | Business Definition | Formula | DAX Measure (`sales`) |
|---|---|---|---|
| **Category Revenue Contribution (%)** | Tỷ trọng đóng góp doanh thu của từng Category | `Category Revenue / Total Revenue` | `Category Revenue Contribution (%)` |
| **Top Category** | Category có Derived Revenue cao nhất trong ngữ cảnh lọc | `TOPN(1, Category, Revenue DESC)` | `Top Category` |
| **Total Products Sold** | Số lượng sản phẩm distinct có phát sinh giao dịch | `COUNT(DISTINCT ProductID)` | `Total Products Sold` |
| **Top 3 Product Share (%)** | Tỷ trọng doanh thu của Top 3 sản phẩm trong từng Category | `Top 3 Products Revenue / Category Revenue` | *(SQL `P1_07`)* |

---

## 3. Customer KPIs

| KPI / Metric | Business Definition | Formula | DAX Measure / Column |
|---|---|---|---|
| **Total Customers** | Số lượng khách hàng distinct phát sinh giao dịch | `COUNT(DISTINCT CustomerID)` | `Total Customers` |
| **Repeat Customers** | Khách hàng có nhiều hơn 1 giao dịch trong kỳ quan sát | `COUNT(CustomerID WHERE TxnCount > 1)` | `Repeat Customers` |
| **Repeat Customers (%)** | Tỷ lệ khách hàng quay lại trong kỳ quan sát | `Repeat Customers / Total Customers` | `Repeat Customers (%)` |
| **Avg Transactions / Customer** | Tần suất giao dịch trung bình trên mỗi khách hàng | `Transaction Count / Total Customers` | `Avg Transactions per Customer` |
| **Top 10 Customer Revenue Share (%)** | Tỷ trọng doanh thu của Top 10 khách hàng dẫn đầu | `Top 10 Customer Revenue / Total Revenue` | `Top 10 Customer Revenue Share (%)` |
| **RFM Metrics** | Recency (ngày từ lần mua cuối đến `2018-05-09`), Frequency, Monetary | `DATEDIFF`, `COUNT(*)`, `SUM(Revenue)` | *(SQL `P1_12`)* |

---

## 4. Employee, Geographic & Discount KPIs

| KPI / Metric | Business Definition | Formula | DAX Measure (`sales`) |
|---|---|---|---|
| **Total Employees** | Số nhân viên bán hàng distinct có giao dịch | `COUNT(DISTINCT SalesPersonID)` | `Total Employees` |
| **Top 5 Employee Share (%)** | Tỷ trọng doanh thu của Top 5 nhân viên | `Top 5 Employee Revenue / Total Revenue` | `Top 5 Employee Share (%)` |
| **Total Cities** | Số thành phố trong bảng `cities` | `COUNT(DISTINCT CityID)` | `Total Cities` |
| **Top 10 City Share (%)** | Tỷ trọng doanh thu của Top 10 thành phố | `Top 10 City Revenue / Total Revenue` | `Top 10 City Share (%)` |
| **Discount Revenue Share (%)** | Tỷ trọng doanh thu theo từng mức chiết khấu (`0%`, `10%`, `20%`) | `Discount Level Revenue / Total Revenue` | `Discount Revenue Share (%)` |
| **Discount Transaction Share (%)** | Tỷ trọng số giao dịch theo từng mức chiết khấu | `Discount Level Txns / Total Txns` | `Discount Transaction Share (%)` |
| **0% Discount Revenue Share (%)** | Tỷ trọng doanh thu từ các đơn không giảm giá (`0%`) | `Revenue(Discount = 0) / Total Revenue` | `0% Discount Revenue Share (%)` |

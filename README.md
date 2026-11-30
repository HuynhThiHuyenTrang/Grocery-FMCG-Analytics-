# Project 1 – Grocery / FMCG Analytics

## Tổng quan dự án (Project Overview)

Dự án phân tích dữ liệu bán hàng ngành hàng tiêu dùng nhanh (Grocery / FMCG) nhằm đánh giá hiệu quả doanh thu, mức độ đóng góp của danh mục, sản phẩm, khách hàng, nhân viên, khu vực địa lý và tác động của chương trình chiết khấu.

Quy trình thực hiện theo định hướng nghiệp vụ:

Business Problem → Data Profiling → Data Quality → Data Model → KPI Design → SQL Analysis → Insights → Power BI Dashboard → Recommendations

---

## Mục tiêu nghiệp vụ (Business Objective)

Phân tích doanh thu, sản phẩm, khách hàng, nhân viên và thị trường theo thời gian để xác định các nhóm đóng góp chính vào kết quả kinh doanh và hỗ trợ doanh nghiệp ưu tiên các hoạt động bán hàng.

---

## Câu hỏi nghiệp vụ (Business Questions)

- Revenue thay đổi như thế nào theo thời gian?
- Category nào đóng góp nhiều nhất vào Revenue?
- Product nào đóng góp nhiều nhất?
- Những khách hàng nào đóng góp nhiều nhất và có rủi ro tập trung hay rời bỏ không?
- Nhân viên nào tạo ra nhiều giao dịch và Revenue nhất?
- Revenue phân bổ như thế nào theo khu vực địa lý (Country và City)?
- Các mức Discount liên quan như thế nào đến Revenue, AOV và sản lượng trên mỗi đơn?

---

## Bộ dữ liệu (Dataset)

Bộ dữ liệu gồm 7 bảng:

- `categories`
- `cities`
- `countries`
- `customers`
- `employees`
- `products`
- `sales`

Bảng `sales` chứa **6,758,125** bản ghi.

Grain xác nhận của bảng `sales`:

> 1 dòng = 1 giao dịch bán hàng (1 sales transaction).

Dữ liệu thô (raw CSV) không được đưa lên GitHub do dung lượng lớn.

---

## Công cụ sử dụng (Tools)

- SQL Server
- SQL Server Management Studio (SSMS)
- Excel
- Power BI
- GitHub

---

## Cấu trúc thư mục (Project Structure)

```text
Grocery-FMCG-Analytics-/
│
├── README.md
│
├── dashboard/
│   └── dashboard_preview.pdf
│
├── data/
│   └── README.md
│
├── docs/
│   ├── business_brief.md
│   ├── data_model.md
│   ├── kpi_dictionary.md
│   ├── analysis_notes.md
│   ├── insights.md
│   ├── executive_summary.md
│   └── images/
│
└── sql/
    ├── P1_01_Data_Profiling.sql
    ├── P1_02_Data_Model_PK_FK.sql
    ├── P1_03_Data_Dictionary.sql
    ├── P1_04_Revenue_Validation.sql
    ├── P1_05_Revenue_Trend.sql
    ├── P1_06_Category_Analysis.sql
    ├── P1_07_Product_Analysis.sql
    ├── P1_08_Customer_Analysis.sql
    ├── P1_09_Employee_Analysis.sql
    ├── P1_10_Geographic_Analysis.sql
    ├── P1_11_Discount_Analysis.sql
    └── P1_12_RFM_Cohort_Elasticity.sql
```

---

## Kết quả chính (Executive Summary)

> Phạm vi phân tích: `6,690,599` giao dịch hợp lệ (`SalesDate` từ `2018-01-01` đến `2018-05-09`) | **Derived Revenue**: `4.289 tỷ` | **Units Sold**: `87.00 triệu` | **Overall AOV**: `641.08`

1. **Xu hướng theo tháng**: Doanh thu đạt đỉnh vào tháng 3 (`~1.032 tỷ`), giảm nhẹ vào tháng 2 (`~929 triệu`, do ít ngày hơn) và đạt `~997 triệu` vào tháng 4; tháng 5 mới ghi nhận đến `09/05/2018` (`~300 triệu`).
2. **Phân bổ rộng theo Category & Product**: Top 4 categories (*Confections* `12.85%`, *Meat* `11.38%`, *Poultry* `10.16%`, *Cereals* `9.86%`) đóng góp `44.26%` doanh thu; Top 20 products chỉ chiếm `8.43%`.
3. **Độ tập trung khách hàng rất thấp**: `98,759` khách hàng đạt trung bình `67.75` giao dịch/người (`36–102`); Top 10 customers chỉ đóng góp `0.0280%` tổng doanh thu.
4. **Phân bổ đồng đều theo Nhân viên & Thành phố**: Tất cả `23` nhân viên tạo doanh thu sát nhau (`184.35M–188.17M`, Top 5 chiếm `21.86%`); `100%` giao dịch thuộc Hoa Kỳ và Top 10 thành phố chiếm `10.98%`.
5. **Discount Elasticity & Cannibalization (Đã kiểm chứng bằng SQL)**: `80.01%` giao dịch diễn ra ở mức `0%` discount (AOV `660.88`). Ở mức `10%` và `20%`, AOV giảm xuống `595.21` và `528.36`, trong khi **số lượng mua trung bình mỗi đơn (`Avg Units per Transaction`) vẫn giữ nguyên ở `~13.00`** trên mọi mức giảm giá và phân khúc giá — cho thấy giảm giá không kéo tăng sản lượng giỏ hàng (`132.47M` tổng tiền chiết khấu).
6. **Phát hiện chất lượng dữ liệu**: `TotalPrice = 0` trên toàn bộ `6,758,125` dòng; `67,526` dòng bị `NULL` `SalesDate`; `Colorado` xuất hiện trong `CityName`; một số mapping Product–Category cần xác minh lại với nghiệp vụ.

### Kết quả phân khúc khách hàng RFM (`P1_12_RFM_Cohort_Elasticity.sql`)

| Phân khúc (Segment) | Số khách hàng | Tỷ trọng | Tần suất TB | Giá trị TB | Tổng doanh thu | Tỷ trọng doanh thu |
|---|---:|---:|---:|---:|---:|---:|
| Loyal Customers | 17,673 | 17.90% | 72.23 | 59,327 | 1,048.49M | 24.44% |
| Standard / Low Engagement | 38,115 | 38.59% | 66.94 | 23,360 | 890.38M | 20.76% |
| Need Attention | 14,694 | 14.88% | 64.20 | 54,370 | 798.91M | 18.63% |
| Champions | 8,048 | 8.15% | 76.27 | 72,861 | 586.39M | 13.67% |
| Recent / Promising | 14,422 | 14.60% | 60.13 | 37,582 | 542.00M | 12.64% |
| At Risk (High Value) | 5,807 | 5.88% | 75.51 | 72,857 | 423.08M | 9.86% |

---

## Hình ảnh Power BI Dashboard

### 1. Executive Overview
![Executive Overview](docs/images/01_executive_overview.png)

### 2. Product & Category Analysis
![Product & Category Analysis](docs/images/02_product_category.png)

### 3. Customer Analysis
![Customer Analysis](docs/images/03_customer_analysis.png)

### 4. Employee & Geographic Analysis
![Employee & Geographic Analysis](docs/images/04_employee_geographic.png)

### 5. Discount Analysis
![Discount Analysis](docs/images/05_discount_analysis.png)

---

## Khuyến nghị nghiệp vụ (Business Recommendations)

1. **Tối ưu chính sách Discount**: Thay giảm giá dàn trải `10%–20%` bằng giảm giá có điều kiện (đơn hàng tối thiểu `>= 650` hoặc mua theo combo) để hạn chế tình trạng *discount cannibalization* (`~132.47M` tiền chiết khấu).
2. **Đẩy mạnh Combo / Cross-sell theo Category chủ lực**: Kết hợp Top 4 categories (*Confections*, *Meat*, *Poultry*, *Cereals*) để tăng số lượng sản phẩm trên mỗi đơn, đồng thời ưu tiên tồn kho cho Top 3 SKU ở các nhóm tập trung cao như *Shell fish* (`17.52%`).
3. **Chăm sóc khách hàng theo phân khúc RFM**: Tập trung giữ chân nhóm *At Risk (High Value)* (`5,807` khách hàng — `9.86%` doanh thu) và *Champions* (`8,048` khách hàng — `13.67%` doanh thu) dựa trên kết quả `P1_12_RFM_Cohort_Elasticity.sql`.
4. **Chuẩn hóa Master Data tại hệ thống nguồn**: Khắc phục `TotalPrice = 0`, `SalesDate` bị `NULL`, `Colorado` trong `CityName` và rà soát lại mapping `CategoryID` của sản phẩm.

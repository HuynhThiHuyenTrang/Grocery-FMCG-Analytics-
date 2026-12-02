# Project 1 – Key Insights & Business Recommendations

## 1. Baseline Metrics (Observed Period: 2018-01-01 to 2018-05-09)

> Scope: `6,690,599` valid transactions (`SalesDate IS NOT NULL`) out of `6,758,125` total rows.

| Metric | Value |
|---|---:|
| Derived Revenue | 4,289,241,828 (`4.289B`) |
| Gross Sales | 4,421,709,902 (`4.422B`) |
| Estimated Discount Amount | 132,468,074 (`132.47M`) |
| Units Sold | 87,003,547 (`87.00M`) |
| Transaction Count | 6,690,599 |
| Overall AOV | 641.08 |
| Active Customers | 98,759 |
| Active Employees | 23 |

---

## 2. Key Business Insights

### Insight 1 – Revenue Trend: Ổn định quanh ~1 tỷ/tháng đầy đủ, tháng 3 cao nhất
- Revenue đạt `1.031B` (Tháng 1), giảm xuống `929M` (Tháng 2, ít ngày hơn), đạt đỉnh `1.032B` (Tháng 3) và `997M` (Tháng 4).
- Tháng 5 mới ghi nhận đến `09/05/2018` (`300M`) nên không so sánh trực tiếp với các tháng đầy đủ.

### Insight 2 – Category Mix: Doanh thu phân bổ rộng, không phụ thuộc 1 danh mục
- Top 4 categories (*Confections* `12.85%`, *Meat* `11.38%`, *Poultry* `10.16%`, *Cereals* `9.86%`) đóng góp `44.26%` tổng Derived Revenue.
- Ngay cả category đứng đầu (*Confections*, `551.36M`) cũng chỉ chiếm `12.85%`, cho thấy danh mục doanh thu cân bằng.

### Insight 3 – Product Concentration: Đuôi dài (Long-tail) rất rõ nét
- Top 20 products chỉ đóng góp `8.43%` tổng doanh thu; sản phẩm đứng đầu (`Bread - Calabrese Baguette`) chiếm `0.44%` (`18.70M`).
- Tuy nhiên, mức độ tập trung nội bộ từng category khác nhau: *Shell fish* có Top 3 products chiếm `17.52%` doanh thu category, trong khi *Confections* chỉ phụ thuộc `9.55%` vào Top 3 products.

### Insight 4 – Customer Base: Phân tán cực rộng & tần suất mua cao trong kỳ
- Toàn bộ `98,759` khách hàng đều có từ `36` đến `102` giao dịch trong kỳ quan sát (trung bình `67.75` giao dịch/khách hàng; `98.51%` nằm trong nhóm `51–100` giao dịch).
- Top 10 customers chỉ đóng góp `0.0280%` tổng doanh thu (`1.202M`), không có rủi ro tập trung vào một nhóm nhỏ khách hàng lớn.
- Khách hàng có AOV cao nhất (`Rick O Hinton`: `1,591.89`) khác với khách hàng có tổng doanh thu cao nhất (`Wayne L Chan`: `126.59K`).

### Insight 5 – Employee Performance: Đóng góp đồng đều giữa 23 nhân viên
- Doanh thu của `23` nhân viên dao động rất sát nhau (`184.35M – 188.17M`); Top 5 chiếm `21.86%` tổng doanh thu.
- AOV theo nhân viên cũng đồng đều quanh mức `644–645`.

### Insight 6 – Geographic Distribution: 100% tại Mỹ, phân tán ngoài Top 10 thành phố
- `100%` doanh thu thuộc United States.
- *Tucson* dẫn đầu (`48.35M`), nhưng Top 10 cities chỉ chiếm `10.98%` tổng doanh thu (`470.93M`) — phần lớn doanh thu nằm ở nhóm thành phố còn lại.

### Insight 7 – Discount Cannibalization Signal: AOV giảm khi mức giảm giá tăng
- `80.01%` giao dịch (`82.48%` doanh thu) không áp dụng giảm giá (`0%`), đạt AOV = `660.88`.
- Ở mức `10%` và `20%` discount, AOV giảm lần lượt xuống `595.21` và `528.36`; tỷ trọng doanh thu thấp hơn tỷ trọng giao dịch (`9.30%` vs `10.02%` ở mức `10%`; `8.22%` vs `9.97%` ở mức `20%`).
- Tổng giá trị chiết khấu ước tính (`Discount Amount`) là `132.47M` (`44.33M` ở mức `10%` + `88.14M` ở mức `20%`).

### Insight 8 – Data Quality Observations cần xử lý trước báo cáo chính thức
- `TotalPrice = 0` trên toàn bộ `6,758,125` dòng; `67,526` dòng (`~1.00%`) bị `NULL` `SalesDate`.
- `Colorado` (tên bang) xuất hiện trong `CityName`.
- Một số Product–Category mapping bất thường (VD: `Bread - Calabrese Baguette` → *Dairy*, `Shrimp - 31/40` → *Cereals*, `Vanilla Beans` → *Poultry*).

---

## 3. Business Recommendations & Impact Estimation

| # | Recommendation | Target Area | Expected Directional Impact |
|---|---|---|---|
| 1 | **Chuyển từ giảm giá dàn trải sang giảm giá có điều kiện** (áp dụng ngưỡng đơn tối thiểu `>= 650` hoặc mua theo combo) | Discount Policy | Bảo vệ một phần trong `~132.47M` tiền chiết khấu và kéo AOV nhóm khuyến mãi tiệm cận mức nền `660.88` |
| 2 | **Thiết kế gói Bundle theo Top 4 Categories** (*Confections*, *Meat*, *Poultry*, *Cereals* — `44.26%` doanh thu) | Product & Category | Tăng `Units per Transaction` và nâng AOV toàn hệ thống (`641.08`) thay vì giảm giá đơn lẻ |
| 3 | **Triển khai CRM / Loyalty theo phân khúc RFM** (chạy `P1_12_RFM_Cohort_Elasticity.sql`) | Customer Retention | Giữ ổn định tần suất mua (`67.75` giao dịch/khách) và upsell riêng cho nhóm AOV cao (`>1,450`) |
| 4 | **Quản trị tồn kho theo độ tập trung Category** (ưu tiên Top 3 SKU ở *Shell fish* `17.52%`, *Grain* `16.69%`; giữ độ rộng danh mục ở *Confections* `9.55%`) | Merchandising | Giảm rủi ro đứt hàng ở các SKU đóng góp cao |
| 5 | **Chuẩn hóa Master Data tại hệ thống nguồn** (`TotalPrice`, `SalesDate`, `Colorado` trong `CityName`, Product–Category mapping) | Data Governance | Đảm bảo độ tin cậy 100% cho báo cáo điều hành và phân tích lợi nhuận (khi bổ sung Cost) |

---

*Chi tiết bảng số liệu, truy vấn SQL và caveats được ghi nhận đầy đủ tại [analysis_notes.md](file:///D:/Data%20Analyst/FMCG/Grocery-FMCG-Analytics-/docs/analysis_notes.md).*

# Project 1 – Executive Summary

## 1. Business Context & Objective

Doanh nghiệp bán lẻ Grocery / FMCG cần xác định các động lực chính tạo nên doanh thu — theo thời gian, danh mục, sản phẩm, khách hàng, nhân viên, khu vực địa lý và mức chiết khấu — nhằm ưu tiên nguồn lực bán hàng và tối ưu chính sách khuyến mãi.

Phân tích được thực hiện trên bộ dữ liệu gồm **7 bảng** (`6,758,125` bản ghi giao dịch trong bảng `sales`), tập trung vào `6,690,599` giao dịch có `SalesDate` hợp lệ trong giai đoạn **`2018-01-01` đến `2018-05-09`**.

---

## 2. Headline Performance

- **Derived Revenue**: `4.289 tỷ` (`4,289,241,828`)
- **Gross Sales**: `4.422 tỷ` (`4,421,709,902`)
- **Estimated Discount Amount**: `132.47 triệu` (`132,468,074`)
- **Units Sold**: `87.00 triệu` (`87,003,547`)
- **Transaction Count**: `6,690,599`
- **Overall AOV**: `641.08`
- **Customer Base**: `98,759` khách hàng (trung bình `67.75` giao dịch/khách trong kỳ)

---

## 3. Key Findings

1. **Doanh thu ổn định quanh ~1 tỷ/tháng đầy đủ**: Tháng 3 đạt cao nhất (`1.032B`), tháng 2 thấp nhất (`929M`), tháng 4 đạt `997M` (tháng 5 mới có dữ liệu đến `09/05` với `300M`).
2. **Cơ cấu doanh thu phân tán rộng, ít rủi ro tập trung**:
   - Top 4 categories (*Confections* `12.85%`, *Meat* `11.38%`, *Poultry* `10.16%`, *Cereals* `9.86%`) chiếm `44.26%` tổng doanh thu.
   - Top 20 products chỉ chiếm `8.43%` doanh thu; Top 10 customers chỉ chiếm `0.0280%`; Top 10 cities chiếm `10.98%`; Top 5 employees chiếm `21.86%` (23 nhân viên đóng góp rất đều).
3. **Tín hiệu Discount Cannibalization**:
   - `80.01%` giao dịch (`82.48%` doanh thu) không giảm giá (`0%`, AOV = `660.88`).
   - Khi mức discount tăng lên `10%` và `20%`, AOV giảm xuống `595.21` và `528.36`, đồng thời tỷ trọng doanh thu thấp hơn tỷ trọng giao dịch.
4. **Vấn đề chất lượng dữ liệu cần khắc phục**: `TotalPrice = 0` toàn bảng `sales`; `67,526` giao dịch thiếu `SalesDate`; `Colorado` xuất hiện trong `CityName`; một số Product–Category mapping bất thường.

---

## 4. Strategic Recommendations

1. **Tái cấu trúc chính sách Discount**: Chuyển từ giảm giá dàn trải `10%–20%` sang giảm giá có điều kiện (đơn hàng từ `>= 650` hoặc mua theo combo) để bảo vệ một phần trong `~132.47M` tiền chiết khấu và giữ AOV tiệm cận mức nền `660.88`.
2. **Đẩy mạnh Bundle / Cross-sell theo Top 4 Categories**: Tạo gói sản phẩm kết hợp *Confections – Meat – Poultry – Cereals* (`44.26%` doanh thu) để tăng `Units per Transaction`.
3. **Quản trị danh mục theo mức độ tập trung SKU**: Đảm bảo tồn kho cho Top 3 SKU ở các category tập trung cao (*Shell fish* `17.52%`, *Grain* `16.69%`), đồng thời duy trì độ rộng danh mục ở *Confections* (`9.55%`).
4. **Ứng dụng phân khúc RFM**: Triển khai chăm sóc riêng cho nhóm *At Risk (High Value)*, *Champions* và nhóm khách có AOV cao (`>1,450`) theo script `P1_12_RFM_Cohort_Elasticity.sql`.
5. **Chuẩn hóa Master Data**: Khắc phục `TotalPrice = 0`, `SalesDate` NULL, `Colorado` trong `CityName` và rà soát Product–Category mapping tại hệ thống nguồn.

---

## 5. Limitations & Scope Notes

- Dataset không chứa `Cost`, `Profit` hoặc `Margin` → chưa thể đánh giá lợi nhuận ròng hay biên lợi nhuận sau khuyến mãi.
- Kỳ dữ liệu chỉ kéo dài ~4 tháng 9 ngày (`2018-01-01` → `2018-05-09`) → các chỉ số tần suất/repeat phản ánh hành vi trong kỳ quan sát, không kết luận về long-term retention hay LTV.

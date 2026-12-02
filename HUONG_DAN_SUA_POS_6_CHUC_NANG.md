# Hướng dẫn phần Bán hàng tại quầy (POS)

Đã cập nhật trực tiếp các file sau trong dự án:

## 1. Danh sách sản phẩm có ảnh và tìm kiếm tự lọc
**Sửa ở đâu:** `src/main/resources/templates/admin/pos/index.html`

**Code đã sửa:** Khu vực `variantSearch`, `variantPicker`, `productCards` và hàm JavaScript `renderProducts()`.

**Dữ liệu ảnh lấy ở đâu:** `src/main/java/com/example/vongtay/sales/PosService.java`, phương thức `variants()`. Truy vấn lấy ảnh chính từ bảng `dbo.hinh_anh_sp` bằng `OUTER APPLY`. Ảnh chỉ hiển thị nếu sản phẩm đã có ảnh trong quản lý sản phẩm.

## 2. Mở nhiều đơn cùng lúc
**Sửa ở đâu:** `src/main/resources/templates/admin/pos/index.html`

**Code đã sửa:** Thanh tab `posTabs`, các hàm `newTab()`, `saveCurrent()`, `switchTab()` và xử lý thêm sản phẩm. Mỗi tab có giỏ hàng, khách hàng, voucher, phương thức thanh toán và mã request riêng. Chuyển tab không làm mất dữ liệu đơn đang mở.

**Lưu ý:** Phiên bản này giữ các đơn nháp ở trạng thái trên trang POS đang mở (trong bộ nhớ trình duyệt). Tải lại/đóng trang sẽ mất các đơn chưa thanh toán; muốn lưu nháp qua lần đăng nhập hoặc máy khác cần thêm bảng đơn nháp vào SQL Server.

## 3. Chọn voucher từ danh sách
**Sửa ở đâu:**
- `src/main/resources/templates/admin/pos/index.html`: trường `voucherCode` đổi thành `select`.
- `src/main/java/com/example/vongtay/sales/VoucherService.java`: thêm `availableForPos()`.
- `src/main/java/com/example/vongtay/sales/PosController.java`: truyền danh sách `vouchers` vào trang POS.

Danh sách chỉ lấy voucher đang bật, còn hạn và còn lượt sử dụng. Việc kiểm tra voucher vẫn được thực hiện lại ở bước thanh toán.

## 4. Tìm khách hàng
**Sửa ở đâu:** `src/main/resources/templates/admin/pos/index.html`

**Code đã sửa:** Thêm ô `customerSearch`, nút `findCustomer`; nút Tìm lọc danh sách khách hàng đã được tải từ server theo tên hoặc số điện thoại. Chọn kết quả tại danh sách bên dưới.

## 5. QR chuyển khoản
**Sửa ở đâu:**
- `src/main/resources/templates/admin/pos/index.html`: khu vực `qrPanel`, hàm `updateQr()`.
- `src/main/java/com/example/vongtay/sales/PosController.java`: đọc cấu hình VietQR và truyền sang giao diện.
- `src/main/resources/application.properties`: thêm ba biến cấu hình ngân hàng.

Cần cấu hình thông tin ngân hàng thật trước khi QR hiển thị:
- `VIETQR_BANK_BIN`: mã BIN ngân hàng theo chuẩn VietQR (ví dụ mã BIN do ngân hàng cung cấp).
- `VIETQR_ACCOUNT_NUMBER`: số tài khoản nhận tiền.
- `VIETQR_ACCOUNT_NAME`: tên chủ tài khoản không dấu theo yêu cầu ngân hàng.

Có thể khai báo các biến môi trường này trong Run/Debug Configuration của IntelliJ. Không nhập thông tin giả. QR chỉ tạo yêu cầu chuyển khoản; nhân viên vẫn phải kiểm tra tiền thực nhận và đánh dấu xác nhận.

## 6. Mã đơn hàng và dấu tích thanh toán
**Sửa ở đâu:**
- `src/main/java/com/example/vongtay/sales/PosService.java`: phương thức `receipt(long id)` bổ sung `orderCode` dạng `POS-{id}` và trạng thái `paid`.
- `src/main/resources/templates/admin/pos/receipt.html`: hiển thị mã đơn hàng và thông báo xanh có dấu tích khi hóa đơn đã thanh toán.

## Kiểm tra
Đã kiểm tra cú pháp JavaScript trong trang POS. Chưa chạy được Maven build trong môi trường chỉnh sửa vì Maven Wrapper không tải được Maven từ Maven Central; cần mở dự án bằng IntelliJ và chạy Maven Reload/`package` để xác nhận trên máy có kết nối Maven.

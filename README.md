# TramTools — Bộ công cụ tăng năng suất cho Autodesk Revit

<p align="center">
  <img src="https://github.com/user-attachments/assets/e6342560-4410-4179-84ee-89a2cbca25c9" alt="TramTools cho Autodesk Revit" width="660" />
</p>

**TramTools** là add-in cho **Autodesk Revit 2022–2027**, giúp làm nhanh các việc BIM hằng ngày: in và xuất file, quản lý view, ghi kích thước, hỗ trợ dựng hình, và một trợ lý AI làm việc ngay trong mô hình đang mở.

Repo này là **kênh tải chính thức**: chỉ chứa bộ cài và ghi chú phát hành. Mã nguồn không công khai tại đây.

**[⬇ Tải bản mới nhất](https://github.com/ndtramk19bk-tech/TramTools/releases/latest/download/TramTools_Installer.exe)**

Bấm nút trên để tải thẳng bộ cài `TramTools_Installer.exe`. Ghi chú các phiên bản xem ở mục [Releases](https://github.com/ndtramk19bk-tech/TramTools/releases).

## Các công cụ

| Panel trên Ribbon | Công cụ |
| --- | --- |
| Account | Info (đăng nhập, gói, ngôn ngữ, cập nhật) · Donate |
| AI | **Tony Assistant**: hỏi về mô hình đang mở hoặc nhờ Tony làm giúp (Revit 2024, 2025 và 2026) |
| Export | Print · Export CAD · Export IFC |
| Views | View Manager |
| Toggles | Tab Thumbnails · Tab Coloring · Tab Documents |
| Annotation | Line Dimension · Rectangular Dimension · Bubbles Switch |
| Elements | Filled Region · XYZ Mapper · Auto Bracing · Framing Direction |
| Families | Combine Family |
| Revit Linked | By Linked View |
| External | Overlay Markups · Navis Viewpoints |
| Modify | SnapShot 4K · Copy VG · Paste VG · Size Colorize |

## Tương thích

- Windows 64-bit
- Autodesk Revit 2022, 2023, 2024, 2025, 2026 và 2027
- Cần kết nối Internet: mỗi tool kiểm tra tài khoản khi khởi động.

## Cài đặt

1. Đóng Autodesk Revit.
2. Tải [`TramTools_Installer.exe`](https://github.com/ndtramk19bk-tech/TramTools/releases/latest/download/TramTools_Installer.exe) (luôn là bản mới nhất).
3. Chạy bộ cài, tick các phiên bản Revit cần cài rồi bấm **Install**.
4. Mở Revit, chọn **TramTools > Account > Info**, đăng nhập bằng email và mã OTP (kiểm tra cả thư mục Spam/Junk).

Sau đó TramTools tự cập nhật từ trang này: khi có bản mới, chỉ cần đóng và mở lại Revit.

> Bộ cài chưa được ký số (code-signed) nên Windows có thể hiện cảnh báo **Unknown Publisher** hoặc SmartScreen. Chỉ tải TramTools từ repo này.

## Các gói

| Gói | Công cụ | Credit AI cho Tony Assistant |
| --- | --- | --- |
| Free | Dùng thử, có giới hạn lượt | Tặng 200 credit khi đăng nhập, một lần mỗi máy |
| Pro · 1 tháng | Dùng tất cả tool không giới hạn | 500 credit dùng trong tháng |
| Pro · 12 tháng | Dùng tất cả tool không giới hạn | 6.000 credit dùng cả năm |
| Premium · vĩnh viễn | Dùng tất cả tool không giới hạn | Tặng 500 credit, sau đó 10 credit/ngày (tối đa 50 credit/tuần) |

Gói credit AI mua thêm không hết hạn. Giá và cách thanh toán (chuyển khoản VietQR) xem trong **TramTools > Account > Info > Nâng cấp**. Gói Premium mua trực tiếp với tác giả: Tram.ngdc@gmail.com.

**Tony Assistant và dữ liệu của bạn:** câu hỏi, dữ liệu mô hình và code C# do Tony viết được gửi đến DeepSeek qua máy chủ TramTools; máy chủ chỉ lưu số token. Mỗi thay đổi Tony làm trên mô hình là một lần Ctrl+Z.

## Góp ý

Gặp lỗi hoặc có ý tưởng tool Revit mới? [Mở một issue](https://github.com/ndtramk19bk-tech/TramTools/issues) và mô tả: việc bạn đang làm tay trong Revit, các đối tượng hoặc view liên quan, và kết quả bạn mong muốn.

# G7 Manager — Hệ thống quản lý thiết bị & điều phối show

Ứng dụng chạy trực tiếp trên PC (Windows / Linux), không cần cài thêm gì, không cần internet, dữ liệu nằm trong 1 file trên máy.
Mở bằng trình duyệt: máy chạy app và các máy khác trong LAN (điện thoại, laptop) đều vào được.

- **22 phân hệ / 132 chức năng**, 5 vai trò: Giám đốc – Kế toán – Thủ kho – Kỹ thuật – Nhân viên
- Dữ liệu: SQLite, 1 file `g7.db` nằm cạnh file chạy (sao lưu = copy file này)
- Bản build: `windows/g7-server.exe` (Windows 10/11 64-bit), `linux/g7-server` (Ubuntu/Debian/CentOS 64-bit)
- Ảnh giao diện thực tế: xem `docs/screenshots/` (9 ảnh)
- Toàn bộ mã nguồn nằm trong `source/` (Go + HTML/CSS/JS thuần, đã nhúng vào file chạy — sửa xong build lại là ra 1 file duy nhất)

---

## 1. Chạy trên Windows (cách nhanh nhất)

1. Giải nén cả thư mục `G7-Manager-v1.0` ra ổ đĩa (ví dụ `D:\G7-Manager-v1.0`). **Không chạy trực tiếp trong file .zip.**
2. Vào thư mục `windows\`, nhấp đúp **`CHAY-TREN-WINDOWS.bat`**.
3. Cửa sổ đen hiện ra các dòng thông tin, trình duyệt tự mở `http://localhost:8080`.
4. Đăng nhập bằng tài khoản mẫu (mục 4) rồi đổi mật khẩu.

> Windows có thể hiện cảnh báo **"Windows protected your PC"** vì file chưa ký số → bấm **More info → Run anyway**.
> Muốn tắt hẳn cảnh báo: chuột phải `g7-server.exe` → Properties → tick **Unblock** → OK.
>
> Đóng cửa sổ đen = tắt app. Dữ liệu vẫn còn trong `windows\g7.db`.

Không muốn dùng file .bat thì nhấp đúp thẳng `g7-server.exe` cũng chạy y như vậy.

## 2. Chạy trên Linux

```bash
cd linux
chmod +x g7-server chay-tren-linux.sh
./chay-tren-linux.sh            # hoặc ./g7-server
```

Mặc định mở cổng 8080. Nếu cổng bận, app tự nhảy sang 8081–8099 và in ra cổng thật.

## 3. Cho máy khác / điện thoại trong LAN dùng chung

Khi khởi động, app in ra:

```
Máy này mở:      http://localhost:8080
Máy khác (LAN):  http://192.168.1.25:8080
```

- Điện thoại/laptop cùng wifi mở đúng địa chỉ `LAN` đó là dùng được (giao diện tự co giãn cho điện thoại).
- Windows lần đầu sẽ hỏi tường lửa → chọn **Allow access** (Private networks).
- Muốn mở cổng bằng tay (Windows, chạy CMD với quyền Admin):
  `netsh advfirewall firewall add rule name="G7 Manager" dir=in action=allow protocol=TCP localport=8080`
- Chỉ dùng trong mạng nội bộ công ty. Không mở cổng ra internet nếu chưa có VPN/HTTPS.

## 4. Tài khoản mẫu (mật khẩu chung: `123456`)

| Đăng nhập | Vai trò | Quyền chính |
|---|---|---|
| `giamdoc` | Giám đốc | Toàn quyền, duyệt phiếu xuất & mua sắm, xem chi phí, nhật ký |
| `ketoan` | Kế toán | Mua sắm, chi phí, thanh toán, báo cáo; xem phiếu (không sửa kho) |
| `kho` | Thủ kho | Danh mục, kho, phiếu xuất, bàn giao, trả đồ, kiểm kê, thẻ kho |
| `kythuat` | Kỹ thuật | Báo hỏng/sửa chữa, duyệt kỹ thuật, đề nghị mua, kiểm nhận |
| `nhanvien` | Nhân viên | Xem thiết bị/kho, lịch show, bàn giao – nhận – trả đồ, báo lỗi |

**Việc đầu tiên khi bàn giao:** vào *Hệ thống → Người dùng & phân quyền* → tạo tài khoản thật, đổi mật khẩu, khoá tài khoản mẫu không dùng.

## 5. Quy trình nghiệp vụ đi theo đúng thứ tự

1. **Danh mục thiết bị – vật tư**: nhóm thiết bị, mã/tên viết tắt, đơn vị tính, định mức tồn tối thiểu (nhập tay hoặc nhập CSV).
2. **Kho & địa điểm**: kho Hà Nội/Đà Nẵng/Sài Gòn, xe show, kho tạm; gán người phụ trách.
3. **Lịch show & đặt chỗ**: tạo show (khách, địa điểm, giờ bắt đầu – kết thúc, người phụ trách), chọn thiết bị đề nghị → hệ thống **giữ chỗ** thiết bị theo khoảng thời gian.
4. **Kiểm tra đủ – thiếu**: đối chiếu tồn kho với thiết bị đã giữ của từng show → báo show nào thiếu bao nhiêu, thiếu món gì; gợi ý đổi lịch / đổi thiết bị / chuyển kho / thuê ngoài.
5. **Phiếu xuất & duyệt**: lập phiếu xuất từ show → thủ kho duyệt → kỹ thuật duyệt → **xuất kho** (trừ tồn, ghi thẻ kho). Có thể xuất từng phần, bổ sung sau.
6. **Bàn giao & nhận**: biên bản kho → người đi show; xác nhận số thực giao, người thực nhận; chuyển tay giữa 2 nhân viên hoặc giữa 2 show (chuyển trách nhiệm).
7. **Trả đồ & tình trạng**: chọn thiết bị đang giữ → ghi số thực trả, phụ kiện, tình trạng, ảnh → kho/kỹ thuật xác nhận → cộng lại tồn kho. Máy tốt về danh sách khả dụng, máy hỏng sang luồng sửa chữa.
8. **Báo hỏng & sửa chữa**: nhân viên báo lỗi → kỹ thuật tiếp nhận, hẹn ngày → trạng thái chưa xử lý / đang sửa / chờ phụ tùng / chờ kinh phí / đã sửa / đã kiểm → xác nhận đạt thì máy trở lại danh sách đi show.
9. **Mua phụ tùng & thiết bị**: kỹ thuật đề nghị → kế toán xử lý (báo giá, nhà cung cấp) → giám đốc duyệt → theo dõi thanh toán (tiền mặt / chuyển khoản / QR) → kho kiểm nhận → nhập kho.
10. **Kiểm kê 90 ngày**: tạo đợt theo kho, phân công người đếm, nhập số thực tế, xử lý chênh lệch bằng phiếu có lý do; hệ thống nhắc đợt kế tiếp.
11. **Báo cáo**: tồn kho, xuất theo show, sửa chữa, chi phí, mức sử dụng thiết bị — tải CSV mở bằng Excel.
12. **Nhật ký hoạt động**: ai tạo/sửa/xuất/bàn giao/trả/duyệt — không sửa, không xoá được.

## 6. 22 phân hệ (mỗi phân hệ 6 chức năng, tổng 132)

Nhóm **Điều hành**: Bảng điều khiển · Kiểm tra đủ – thiếu · Cảnh báo & thông báo · Báo cáo
Nhóm **Tài sản**: Danh mục thiết bị – vật tư · Kho & địa điểm · Báo hỏng & sửa chữa · Kiểm kê 90 ngày · Thẻ kho & biến động · Lịch sử từng máy
Nhóm **Vận hành**: Lịch show & đặt chỗ · Phiếu xuất & duyệt · Bàn giao & nhận · Trả đồ & tình trạng
Nhóm **Tài chính**: Mua phụ tùng & thiết bị · Chi phí & thanh toán
Nhóm **Hệ thống**: Người dùng & phân quyền · Nhật ký hoạt động · Cài đặt hệ thống · Hướng dẫn sử dụng · 132 chức năng · Tích hợp & mở rộng

Vào menu **Hệ thống → 132 chức năng** để xem đủ 132 dòng mô tả, đối chiếu với tài liệu khách đưa.

## 7. Dữ liệu, sao lưu, phục hồi

- File dữ liệu: `g7.db` (cùng thư mục với file chạy). Có `g7.db-wal`, `g7.db-shm` đi kèm — khi copy sao lưu thì copy cả 3, hoặc tắt app rồi copy `g7.db`.
- Trong app: **Cài đặt → Sao lưu & phục hồi** → *Tải bản sao lưu (.db)* / *Phục hồi từ file*.
- Bắt đầu nhập dữ liệu thật: bấm **Xoá dữ liệu demo** (giữ lại tài khoản và danh mục kho) — hoặc chạy `g7-server.exe --reset` để tạo lại dữ liệu mẫu từ đầu.
- Nên đặt lịch sao lưu hằng ngày: copy `g7.db` sang ổ khác / Google Drive (Windows Task Scheduler, hoặc `robocopy`).

## 8. Các tuỳ chọn khi khởi động

```
g7-server.exe                 # mặc định cổng 8080, tự mở trình duyệt
g7-server.exe --port 9000     # đổi cổng
g7-server.exe --no-browser    # không tự mở trình duyệt (dùng khi chạy nền)
g7-server.exe --db D:\data\g7.db   # đặt file dữ liệu ở nơi khác
g7-server.exe --reset         # xoá dữ liệu, tạo lại dữ liệu mẫu
```

Chạy cùng lúc nhiều bản (ví dụ 1 bản thật + 1 bản thử): thêm `--port` và `--db` khác nhau.

## 9. Chạy như dịch vụ nền (không cần mở cửa sổ)

**Windows** – Task Scheduler: Create Task → Trigger *At startup* → Action *Start a program* →
`D:\G7-Manager-v1.0\windows\g7-server.exe`, Arguments `--no-browser`, Start in `D:\G7-Manager-v1.0\windows`.
(Hoặc dùng NSSM: `nssm install G7Manager "...\g7-server.exe" --no-browser`.)

**Linux** – `sudo nano /etc/systemd/system/g7.service`:

```ini
[Unit]
Description=G7 Manager
After=network.target

[Service]
WorkingDirectory=/opt/g7
ExecStart=/opt/g7/g7-server --no-browser --port 8080
Restart=always

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload && sudo systemctl enable --now g7
```

## 10. Build lại từ mã nguồn (khi cần sửa giao diện / thêm trường)

Yêu cầu: Go 1.22+ (khuyến nghị 1.24 trở lên).

```bash
cd source
./build.sh
# hoặc build tay:
CGO_ENABLED=0 GOOS=windows GOARCH=amd64 go build -ldflags "-s -w" -o ../windows/g7-server.exe .
CGO_ENABLED=0 GOOS=linux   GOARCH=amd64 go build -ldflags "-s -w" -o ../linux/g7-server .
```

Cấu trúc mã nguồn:

| File | Nội dung |
|---|---|
| `main.go` | khởi động, cổng, mở trình duyệt, nhúng web vào file chạy |
| `db.go` | schema SQLite + dữ liệu mẫu |
| `api.go` | định tuyến, đăng nhập, phân quyền theo vai trò (ma trận quyền) |
| `meta.go` | 22 phân hệ / 132 chức năng, định nghĩa 8 bảng danh mục, cột hiển thị |
| `crud.go` | CRUD tổng quát cho các bảng danh mục, tìm kiếm, phân trang, CSV |
| `biz.go` | nghiệp vụ: giữ chỗ, kiểm tra thiếu, phiếu xuất + duyệt, bàn giao, trả, sửa chữa, mua sắm, kiểm kê, cảnh báo, báo cáo |
| `web/app.js` | toàn bộ giao diện (router, trang, modal, form, in phiếu) |
| `web/style.css` | giao diện, responsive cho điện thoại, kiểu in A4 |

Muốn đổi tên công ty, logo, màu sắc: **Cài đặt** trong app (không cần build lại).
Muốn thêm trường dữ liệu: sửa `db.go` (schema) + `meta.go` (cấu hình cột) + `web/app.js` (form) rồi build lại.

## 11. Ghi chú kỹ thuật

- Backend Go thuần + SQLite (driver thuần Go, không cần CGO) → file chạy duy nhất, không phụ thuộc DLL, không cần cài .NET/Node/Java.
- Frontend HTML/CSS/JS thuần, nhúng trong file chạy → không cần web server riêng.
- Mật khẩu lưu dạng băm + salt, phiên đăng nhập bằng cookie, mọi thao tác ghi đều ghi nhật ký kèm người thực hiện.
- Phân quyền kiểm tra ở cả server (API) và giao diện (ẩn nút không có quyền).
- Dung lượng: app ~11 MB; dữ liệu vài chục nghìn bản ghi vẫn chạy mượt trên máy văn phòng.

## 12. Xử lý sự cố nhanh

| Hiện tượng | Cách xử lý |
|---|---|
| Nháy cửa sổ đen rồi tắt | Mở CMD tại thư mục `windows`, chạy `g7-server.exe` để xem lỗi; thường do file bị chặn (Unblock) hoặc thiếu quyền ghi thư mục → chuyển sang `D:\` |
| Trình duyệt không tự mở | Mở tay `http://localhost:8080` |
| Cổng 8080 bị chiếm | App tự nhảy cổng khác và in ra, hoặc chạy `--port 9000` |
| Máy khác trong LAN không vào được | Kiểm tra tường lửa Windows (Allow), cùng wifi/LAN, dùng đúng IP app in ra |
| Quên mật khẩu giám đốc | Vào `windows\`, chạy `g7-server.exe --reset` sẽ tạo lại dữ liệu mẫu (mất dữ liệu) — hoặc copy `g7.db` ra chỗ khác rồi mở bằng DB Browser for SQLite để đổi `users.pin_hash` |
| Dữ liệu lỗi sau khi restore | Tắt app, thay lại file `g7.db` từ bản sao lưu gần nhất |

---

Bản giao: mã nguồn đầy đủ + bản chạy sẵn cho Windows và Linux + hướng dẫn này.
Muốn thêm chức năng ngoài 132 mục (mã QR in nhãn thiết bị, thông báo Telegram/Zalo, xuất PDF phiếu bàn giao có chữ ký, đồng bộ nhiều chi nhánh…) thì mô tả luồng nghiệp vụ, sẽ bổ sung vào cùng mã nguồn này.

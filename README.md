# VaultPay NFC

Ứng dụng Flutter + Node.js/Express + MongoDB tái lập luồng mobile VaultPay từ Figma và bổ sung module đọc NFC EMV trên Android.

Phạm vi NFC của bản này chỉ đọc dữ liệu contactless công khai/phù hợp cho nghiên cứu: PPSE/FCI, AID, Application Label/Preferred Name khi có, PAN được che/masked, ngày hết hạn khi có và nhật ký APDU đã mask. Ứng dụng không thực hiện GENERATE AC, không giả lập thanh toán và không đọc CVV/Track 2 đầy đủ.

## Cấu trúc

- `flutter_app`: Flutter Android client.
- `backend`: Express API + Mongoose + MongoDB.
- API mặc định: `http://10.0.2.2:5000/api/v1`.
- MongoDB mặc định: `mongodb://localhost:27017/nfc_app_db`.

## Tài khoản demo

Có thể đăng ký trực tiếp trên màn hình đăng ký. Backend không tạo tài khoản mặc định.

## Biến môi trường

Backend dùng `.env`:

PORT=5000
MONGO_URI=mongodb://localhost:27017/nfc_app_db
JWT_SECRET=super_secret_jwt_key_2026
JWT_REFRESH_SECRET=super_secret_refresh_key_2026
AES_SECRET_KEY=12345678901234567890123456789012

Không đưa các secret trên vào production. Thay toàn bộ bằng secret ngẫu nhiên.

## Ghi chú Android Emulator

Android Emulator thường không thể mô phỏng NFC phần cứng. Muốn test đọc thẻ NFC thật, chạy app trên điện thoại Android có NFC. Emulator vẫn dùng được để kiểm tra UI, auth, API, MongoDB và QR.

## Phiên bản package chính

Bản source sử dụng `nfc_manager 4.2.1`, `local_auth 3.0.2`, `mobile_scanner 7.4.0` và `flutter_secure_storage 10.3.1`.

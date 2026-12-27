# Đêm 11 Tháng 12 (Godot 4.3)
## Thư mục
main.tscn (scene gốc; menu và phòng dựng bằng code, chưa dùng prefab)
scripts/  GameManager (StateMachine, Clue, Ending) · Main (Intro, Menu, Settings, Pause, Notes, thoại) · InputController (HUD) · PlayerController · InteractionSystem · AudioManager (âm thanh tổng hợp) · SaveSystem · SettingsManager
shaders/vhs.gdshader (grain, CRT, VHS, aberration, vignette); dấu ngày là Label đỏ trong Main.gd
ios/ExportOptions.plist · build_ipa.sh · .github/workflows/ios-ipa.yml

## Build
- Không có Mac: đẩy lên GitHub, chạy workflow ios-ipa, tải artifact (IPA CHƯA KÝ). Phải ký bằng Sideloadly/AltStore với Apple ID của bạn mới cài được; tài khoản miễn phí hết hạn sau 7 ngày.
- Có Mac: đổi bundle ID trong export_presets.cfg và ios/ExportOptions.plist, rồi `TEAM_ID=XXXX ./build_ipa.sh`. TestFlight cần Apple Developer trả phí, đổi method thành app-store-connect.

## Cốt truyện / kết thúc
Quạt (rút điện vẫn quay) -> dây điện (mất điện, hiện bùa) -> tủ (nhật ký, chìa) -> cửa.
Phơi bày: đủ 3 manh mối. Thoát thân: thiếu manh mối quạt. Ám ảnh: hết tỉnh táo. Mở cửa sớm: lặp phòng.

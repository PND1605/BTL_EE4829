====================================================================
HƯỚNG DẪN CHẠY MÃ NGUỒN MÔ PHỎNG MATLAB / SIMULINK
Học phần: EE4829 – Điều khiển nối mạng (Học kỳ 2026.1)
Đề tài: Giữ đội hình đa UAV kết hợp tránh vật cản dựa trên
        điều khiển bền vững H∞ và Trường thế nhân tạo cải tiến
Nhóm thực hiện: Phan Nhật Dũng (20236130) & Đỗ Hiểu Vinh (20236368)
Mã lớp học phần: 173132
====================================================================

1. YÊU CẦU MÔI TRƯỜNG
- MATLAB / Simulink phiên bản R2022b trở lên.
- Tất cả các tập lệnh đều sử dụng đường dẫn tương đối tự động theo
  thư mục chứa file (fileparts(mfilename('fullpath'))), có thể đặt
  thư mục ở bất kỳ vị trí nào trên máy tính.

2. DANH MỤC TỆP CHÍNH
- run_all.m            : Tập lệnh chạy tổng hợp toàn bộ 3 phần mô phỏng
                         (Mục 5.1, Mục 5.2.1 và Mục 5.2.2).
- params_51.m          : Tham số UAV, bộ điều khiển H∞ quy đổi K_X và
                         4 kịch bản cơ động của Leader (Mục 5.1).
- build_51.m           : Xây dựng tự động mô hình Formation_51.slx từ
                         mô hình cơ sở Improved_APF_R2022b.slx.
- run_51.m             : Chạy 4 kịch bản giữ đội hình 3 UAV, xuất
                         results/Fig16.png–Fig26.png và results_51.csv.
- APF_Guidance.m       : Hàm thuật toán Improved APF (Eqs. 36–47).
- params_521.m         : Tham số kịch bản 1 UAV tránh 3 vật cản (5.2.1).
- apf_single.m         : Kiểm chứng so sánh K_alert = 0.75 vs 1.50, xuất
                         Fig27.png, Fig28.png, Fig28_mode.png, summary_521.mat.
- params_52.m          : Tham số đội hình 3 UAV + 3 vật cản Case 1/Case 2.
- build_52.m           : Xây dựng tự động mô hình Formation_APF_52.slx.
- run_52.m             : Chạy Case 1 & Case 2, xuất Fig29.png–Fig33.png
                         và results/results_52.csv.
- play_visual_52.m     : Phát hoạt ảnh trực quan 2D/3D & trạng thái mode
                         thời gian thực cho mô hình Formation_APF_52.slx.
- go52.m               : Tập lệnh khởi chạy play_visual_52.m kèm ghi log.

3. CÁCH CHẠY MÔ PHỎNG
- Mở MATLAB, chuyển thư mục làm việc (Current Folder) vào 03_Code_Matlab.
- Cách 1 (chạy toàn bộ): gõ lệnh
      run_all
  (hoặc từ dòng lệnh hệ điều hành: matlab -batch "run('run_all.m')").
- Cách 2 (chạy riêng từng phần):
      run_51          % Mục 5.1 (dùng Formation_51.slx có sẵn)
      apf_single      % Mục 5.2.1 (so sánh K_alert = 0.75 và 1.50)
      run_52          % Mục 5.2.2 (Case 1 & Case 2 trên Formation_APF_52.slx)
      play_visual_52  % Hoạt ảnh trực quan Case 1

4. KẾT QUẢ MÔ PHỎNG ĐÃ KIỂM CHỨNG
Toàn bộ đồ thị (Fig16.png – Fig33.png) và bảng số liệu (results_51.csv,
results_52.csv, summary_521.mat) được lưu sẵn trong thư mục results/.
====================================================================

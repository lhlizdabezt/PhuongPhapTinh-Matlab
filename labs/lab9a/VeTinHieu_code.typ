#import "../style_lab5_8.typ": giaithich
#import "@preview/codly:1.3.0": codly-offset

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 4.
  #codly-offset(offset: 0)
  ```matlab
  function buttonDrawButtonPushed(app, ~)
      f = app.EditFieldF.Value;
      fs = app.EditFieldFs.Value;
      t = app.EditFieldT.Value;
  ```
  #giaithich((
    (
      [1],
      [Định nghĩa hàm xử lý khi nhấn nút. Dấu `~` bỏ qua dữ liệu sự kiện vì phép vẽ chỉ cần đối tượng ứng dụng.],
    ),
    ([2], [Đọc tần số tín hiệu từ ô số, theo đơn vị héc.]),
    ([3], [Đọc tần số lấy mẫu, theo đơn vị héc.]),
    ([4], [Đọc thời gian vẽ, theo đơn vị giây.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 5 đến 10.
  #codly-offset(offset: 4)
  ```matlab
      if ~all(isfinite([f fs t])) || f < 0 || fs <= 0 || t < 0
          msg = 'Cần f ≥ 0, fs > 0, t ≥ 0 và các giá trị hữu hạn.';
          uialert(app.UIFigure, msg, 'Dữ liệu không hợp lệ');
          return
      end
      if ~isfinite(1/fs) || fs*t > 1e6
  ```
  #giaithich((
    (
      [5],
      [Kiểm tra ba giá trị hữu hạn, tần số tín hiệu và thời gian không âm, tần số lấy mẫu dương.],
    ),
    ([6], [Chuẩn bị thông báo nêu điều kiện của ba đầu vào.]),
    ([7], [Hiện hộp thoại ngay trong cửa sổ ứng dụng.]),
    ([8], [Dừng xử lý trước khi tính bước lấy mẫu hoặc thay đồ thị.]),
    ([9], [Kết thúc phần kiểm tra các ô số.]),
    (
      [10],
      [Loại bước lấy mẫu vượt miền biểu diễn hoặc yêu cầu tạo quá một triệu khoảng lấy mẫu.],
    ),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 11 đến 16.
  #codly-offset(offset: 10)
  ```matlab
          msg = 'Hãy giảm thời gian hoặc chọn tần số lấy mẫu khác.';
          uialert(app.UIFigure, msg, 'Lưới lấy mẫu không hợp lệ');
          return
      end
      n = 0:1/fs:t;
      s = 2*sin(2*pi*f*n);
  ```
  #giaithich((
    ([11], [Chỉ dẫn người dùng chỉnh thời gian hoặc tần số lấy mẫu.]),
    ([12], [Hiện thông báo về kích thước hoặc bước của lưới.]),
    ([13], [Dừng trước khi cấp phát vectơ thời gian.]),
    ([14], [Kết thúc phần kiểm tra lưới.]),
    (
      [15],
      [Tạo vectơ thời gian từ 0 giây với bước `1/fs`, theo cú pháp của giáo trình.],
    ),
    (
      [16],
      [Tính giá trị tức thời của tín hiệu hình sin tại từng mốc thời gian.],
    ),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 17 đến 21.
  #codly-offset(offset: 16)
  ```matlab
      if any(~isfinite(s))
          uialert(app.UIFigure, 'Hãy giảm f hoặc t.', ...
              'Không tính được tín hiệu');
          return
      end
  ```
  #giaithich((
    (
      [17],
      [Kiểm tra các giá trị tính được, kể cả khi tích trong đối số vượt miền số hữu hạn.],
    ),
    ([18], [Mở lời gọi báo lỗi tràn số và chuyển tiêu đề sang dòng kế tiếp.]),
    ([19], [Đặt tiêu đề hộp thoại báo lỗi tính tín hiệu.]),
    ([20], [Dừng trước khi vẽ các mẫu không hữu hạn.]),
    ([21], [Kết thúc phần kiểm tra vectơ tín hiệu.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 22 đến 26.
  #codly-offset(offset: 21)
  ```matlab
      p = plot(app.UIAxes, n, s, 'LineWidth', 1.5);
      if isscalar(n)
          p.Marker = 'o';
      end
  end
  ```
  #giaithich((
    ([22], [Vẽ các mẫu lên đúng hệ trục của ứng dụng bằng nét liền.]),
    ([23], [Xét riêng trường hợp vectơ thời gian chỉ có một phần tử.]),
    ([24], [Đánh dấu mẫu duy nhất để vẫn thấy kết quả trên đồ thị.]),
    ([25], [Kết thúc phần định dạng mẫu đơn.]),
    ([26], [Kết thúc hàm xử lý nút của ứng dụng tín hiệu hình sin.]),
  ))
]

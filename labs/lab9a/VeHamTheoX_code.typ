#import "../style_lab5_8.typ": giaithich
#import "@preview/codly:1.3.0": codly-offset

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 6.
  #codly-offset(offset: 0)
  ```matlab
  function buttonDrawButtonPushed(app, ~)
      fs = app.EditFieldFs.Value;
      t = app.EditFieldT.Value;
      if ~all(isfinite([fs t])) || fs <= 0 || t < 0
          msg = 'Cần fs > 0, t ≥ 0 và cả hai giá trị hữu hạn.';
          uialert(app.UIFigure, msg, 'Dữ liệu không hợp lệ');
  ```
  #giaithich((
    (
      [1],
      [Khai báo hàm xử lý nút vẽ. Dấu `~` cho biết hàm không dùng dữ liệu sự kiện.],
    ),
    ([2], [Đọc tần số lấy mẫu, theo đơn vị héc.]),
    ([3], [Đọc thời gian vẽ, theo đơn vị giây.]),
    (
      [4],
      [Kiểm tra hai tham số hữu hạn, tần số lấy mẫu dương và thời gian không âm.],
    ),
    ([5], [Chuẩn bị thông báo nêu các điều kiện của hai ô số.]),
    ([6], [Báo lỗi trong chính cửa sổ ứng dụng.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 7 đến 12.
  #codly-offset(offset: 6)
  ```matlab
          return
      end
      if ~isfinite(1/fs) || fs*t > 1e6
          msg = 'Hãy giảm thời gian hoặc chọn tần số lấy mẫu khác.';
          uialert(app.UIFigure, msg, 'Lưới lấy mẫu không hợp lệ');
          return
  ```
  #giaithich((
    ([7], [Dừng trước khi sinh lưới mẫu hoặc thay đồ thị.]),
    ([8], [Kết thúc phần kiểm tra hai ô số.]),
    (
      [9],
      [Chặn bước lấy mẫu vượt miền biểu diễn và yêu cầu tạo quá nhiều mẫu.],
    ),
    ([10], [Chuẩn bị hướng dẫn chọn lại dữ liệu lấy mẫu.]),
    ([11], [Hiện hộp thoại thông báo lỗi của lưới mẫu.]),
    ([12], [Dừng trước khi cấp phát lưới mẫu.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 18.
  #codly-offset(offset: 12)
  ```matlab
      end
      x = 0:1/fs:t;
      ham = strtrim(app.EditFieldFunction.Value);
      try
          f = str2func(['@(x)', ham]);
          y = f(x);
  ```
  #giaithich((
    ([13], [Kết thúc phần kiểm tra kích thước và bước lấy mẫu.]),
    ([14], [Tạo vectơ thời gian lấy mẫu từ 0 giây.]),
    ([15], [Đọc biểu thức dạng văn bản, bỏ khoảng trắng ở hai đầu.]),
    ([16], [Bắt đầu phần kiểm tra, chuyển đổi và tính giá trị biểu thức.]),
    ([17], [Ghép tiền tố `@(x)` để tạo hàm ẩn danh một biến theo giáo trình.]),
    ([18], [Truyền vectơ `x` vào hàm để tính giá trị trên toàn lưới.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 19 đến 24.
  #codly-offset(offset: 18)
  ```matlab
          if isnumeric(y) && isscalar(y)
              y = y + zeros(size(x));
          end
          sameSize = isequal(size(y), size(x));
          if ~isnumeric(y) || ~isreal(y) || ~sameSize ...
                  || any(~isfinite(y))
  ```
  #giaithich((
    ([19], [Kiểm tra kết quả có phải một hằng số dạng số hay không.]),
    ([20], [Lặp hằng số theo đúng kích thước của vectơ mẫu.]),
    ([21], [Kết thúc nhánh xử lý biểu thức hằng.]),
    (
      [22],
      [Kiểm tra biểu thức có trả một giá trị cho mỗi mốc thời gian theo đúng dạng của vectơ hay không.],
    ),
    ([23], [Loại kết quả phi số, phức hoặc sai kích thước.]),
    ([24], [Loại kết quả chứa giá trị không hữu hạn.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 25 đến 30.
  #codly-offset(offset: 24)
  ```matlab
              error('Bai9A:GiaTriHam', 'Cần mẫu thực, hữu hạn.');
          end
      catch
          msg = 'Kiểm tra biểu thức và các phép toán .*, ./, .^.';
          uialert(app.UIFigure, msg, 'Không vẽ được hàm');
          return
  ```
  #giaithich((
    ([25], [Chuyển kết quả bất hợp lệ sang nhánh xử lý lỗi chung.]),
    ([26], [Kết thúc phần kiểm tra vectơ kết quả.]),
    ([27], [Xử lý cả lỗi cú pháp, lỗi tính hàm và lỗi giá trị.]),
    ([28], [Nhắc kiểm tra cú pháp và các phép toán áp dụng theo từng phần tử.]),
    ([29], [Hiện thông báo lỗi trên cửa sổ ứng dụng.]),
    ([30], [Dừng xử lý và giữ kết quả vẽ hợp lệ gần nhất.]),
  ))
]

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 31 đến 36.
  #codly-offset(offset: 30)
  ```matlab
      end
      p = plot(app.UIAxes, x, y, 'LineWidth', 1.5);
      if isscalar(x)
          p.Marker = 'o';
      end
  end
  ```
  #giaithich((
    ([31], [Kết thúc khối bắt lỗi.]),
    ([32], [Vẽ các cặp giá trị đã kiểm tra lên đúng hệ trục.]),
    ([33], [Kiểm tra trường hợp lưới chỉ có một điểm.]),
    ([34], [Đánh dấu mẫu duy nhất trên đồ thị.]),
    ([35], [Kết thúc phần định dạng mẫu đơn.]),
    ([36], [Kết thúc hàm xử lý nút của ứng dụng vẽ hàm theo biểu thức.]),
  ))
]

#import "../style_lab5_8.typ": *
#show: report.with("9A", "MATLAB APP DESIGNER")

= Ví dụ 1. Vẽ tín hiệu hình sin

== Mô hình tín hiệu và các mốc lấy mẫu

Trong Ví dụ 1 của _Giáo trình thực hành Phương pháp tính 2026_ (tr. 53–61), ứng dụng nhận tần số tín hiệu $f$, tần số lấy mẫu $f_s$ và thời gian vẽ $t$. Ký hiệu `n` trong mã là vectơ thời gian. Với $n_k$ là thời gian của mẫu thứ $k$, bước lấy mẫu và giá trị tín hiệu tại mỗi mẫu được xác định bởi

$
  Delta t = 1/f_s, quad n_k = k Delta t, quad
  s(n_k) = 2 sin(2 pi f n_k).
$

Chỉ số $k$ bắt đầu từ 0 và tăng từng đơn vị cho đến mốc cuối không vượt quá $t$. Khi $f_s t$ là số nguyên, lưới có $f_s t + 1$ mẫu tính cả hai đầu. Đối số $2 pi f n_k$ có đơn vị rađian. Hệ số 2 đặt biên độ đỉnh bằng 2 V.

Với dữ liệu mặc định $f = 10$ Hz, $f_s = 1000$ Hz và $t = 5$ s, bước lấy mẫu bằng $0.001$ s. Có $5001$ mẫu từ 0 đến 5 s và 50 chu kỳ trong khoảng này. Tại các mẫu $n_(25)$ và $n_(75)$, thay trực tiếp vào công thức cho

$
  s(0.025) = 2 sin(pi/2) = 2 " V", quad
  s(0.075) = 2 sin(3 pi/2) = -2 " V".
$

Với bộ dữ liệu được nêu trong phần mô tả ở trang 60, $f = 3$ Hz, $f_s = 1000$ Hz và $t = 2$ s. Bước lấy mẫu giữ nguyên, số mẫu giảm còn $2001$, chu kỳ tăng lên $1/3$ s và đồ thị có sáu chu kỳ. Hai mẫu dùng để kiểm tra dấu tại cực trị là

$
  s(0.25) = 2 sin(3 pi/2) = -2 " V", quad
  s(0.75) = 2 sin(9 pi/2) = 2 " V".
$

Hình minh họa ở trang 61 hiển thị ô thời gian bằng 3 s nên có chín chu kỳ. Bản chạy với 2 s dùng bộ tham số viết trong phần mô tả và đạt đúng sáu chu kỳ.

== Thiết kế giao diện trong App Designer

Ứng dụng `VeTinHieu` dùng bố cục `Blank App`. Cột trái chứa ba ô số và nút vẽ. Hệ trục bên phải hiển thị thời gian theo giây, biên độ theo vôn. Các tên thành phần dưới đây tương ứng với tên được dùng trong hàm xử lý nút.

#bang(
  ([Thành phần], [Loại và mục đích], [Giá trị mặc định]),
  (
    ([`EditFieldF`], [Ô số nhập tần số tín hiệu, Hz], [10]),
    ([`EditFieldFs`], [Ô số nhập tần số lấy mẫu, Hz], [1000]),
    ([`EditFieldT`], [Ô số nhập thời gian vẽ, s], [5]),
    ([`buttonDraw`], [Nút thực thi phép vẽ], [Vẽ tín hiệu]),
    ([`UIAxes`], [Hệ trục nhận dữ liệu mẫu], [Tín hiệu hình sin]),
  ),
  columns: (0.95fr, 1.65fr, 0.9fr),
)

Trong chế độ `Design View`, thuộc tính `Text` của nhãn mô tả đại lượng và đơn vị, còn thuộc tính `Value` của ô số đặt giá trị mặc định. Chọn `Add ButtonPushedFcn callback` trên nút vẽ để liên kết sự kiện với hàm `buttonDrawButtonPushed`. Phần khởi tạo thành phần tạo cửa sổ, các ô nhập liệu và hệ trục theo bố cục đã lưu. Hàm khởi tạo đăng ký cửa sổ với ứng dụng để đóng đúng cửa sổ khi xóa thể hiện đang chạy.

== Mã MATLAB và giải thích từng dòng

Hàm xử lý đọc các ô số, kiểm tra dữ liệu, tạo vectơ thời gian, tính biên độ rồi gọi `plot` với `UIAxes` đã chỉ định. Giới hạn một triệu khoảng lấy mẫu giúp tránh cấp phát vectơ quá lớn từ một lần nhập. Nếu $t=0$ hoặc bước lấy mẫu lớn hơn $t$, hệ trục thể hiện mẫu duy nhất bằng một dấu tròn.

#include "VeTinHieu_code.typ"

== Hình chụp và kiểm tra kết quả

Mở `VeTinHieu` trong App Designer, chọn `Run` và nhấn nút *Vẽ tín hiệu*. Lần chạy thứ nhất dùng dữ liệu mặc định. Lần chạy thứ hai đổi $f$ thành 3 Hz và $t$ thành 2 s. Đồ thị thứ hai thay đồ thị trước đó trên cùng hệ trục.

#hinh(
  image("assets/ve_tin_hieu_mac_dinh.png", width: 100%),
  [Giao diện vẽ tín hiệu với $f=10$ Hz, $f_s=1000$ Hz và $t=5$ s. Trục thời gian bao quát 50 chu kỳ.],
)

#hinh(
  image("assets/ve_tin_hieu_3hz.png", width: 100%),
  [Tín hiệu sau khi sửa $f=3$ Hz và $t=2$ s. Sáu chu kỳ xuất hiện trên khoảng 0 đến 2 s.],
)

Ở cả hai lần chạy, số phần tử của vectơ trên trục thời gian trùng với số mẫu tính tay. Khi nhập $f_s=0$, nút vẽ mở thông báo và giữ đường đang hiển thị. Khi đặt $t=0$ với $f_s$ hợp lệ, đầu ra là mẫu tại gốc tọa độ.

#pagebreak(weak: true)

= Ví dụ 2. Vẽ tín hiệu theo biểu thức

== Tính giá trị hàm tại các mốc thời gian

Ví dụ 2 (tr. 61–63) thay ô tần số tín hiệu bằng một ô văn bản. Người dùng nhập thân hàm theo biến $x$. Ứng dụng `VeHamTheoX` giữ hai ô nhập $f_s$ và $t$ cùng nút vẽ. Với bước lấy mẫu $1/f_s$, quy trình tính là

$
  x_k = k/f_s, quad y_k = g(x_k), quad 0 <= x_k <= t.
$

Đặt $g(x)=sin(x)+cos(2x)$ theo biểu thức mặc định trong giáo trình. Giữ $f_s=1000$ Hz và $t=5$ s, ta được $5001$ mốc từ 0 đến 5 s. Tại hai đầu khoảng và hai mốc giữa, thay $x_k$ vào hàm cho các giá trị sau. Các đối số trong hàm sin và cos tính theo rađian.

#bang(
  ([$x_k$ (s)], [Phép thế], [$y_k$]),
  (
    ([0], [$sin(0)+cos(0)$], [1.000000000]),
    ([1], [$sin(1)+cos(2)$], [0.425324148]),
    ([3], [$sin(3)+cos(6)$], [1.101290295]),
    ([5], [$sin(5)+cos(10)$], [−1.797995804]),
  ),
  columns: (0.8fr, 1.7fr, 0.95fr),
)

== Thiết kế giao diện và cú pháp nhập

Ô `EditFieldFunction` có loại văn bản, nhãn *Biểu thức theo x* và giá trị mặc định `sin(x)+cos(2*x)`. Các ô `EditFieldFs`, `EditFieldT` vẫn là ô số và có giá trị mặc định lần lượt là 1000 Hz và 5 s. Nút `buttonDraw` gọi hàm xử lý riêng của ứng dụng này, còn `UIAxes` nhận giá trị tính trên lưới thời gian.

Phần mềm ghép tiền tố `@(x)` với biểu thức người dùng nhập để tạo một hàm ẩn danh bằng `str2func`. Người dùng chỉ nhập thân hàm. Khi tính trên một vectơ, các phép lũy thừa, tích và thương giữa các phần tử tương ứng dùng `.^`, `.*` và `./`. Chẳng hạn, chuỗi `x.^2-2.*x+1` thực hiện từng phép tính tại từng mốc $x_k$. Nếu nhập hằng số 3, mọi mẫu có cùng giá trị 3.

== Mã MATLAB và giải thích từng dòng

Hàm xử lý kiểm tra lưới trước khi tạo hàm ẩn danh. Kết quả phải có đúng dạng của vectơ $x$ và gồm các giá trị số thực hữu hạn. Nếu biểu thức sai cú pháp hoặc tạo mẫu không hợp lệ, thông báo xuất hiện trước khi đường đang vẽ bị thay thế.

#include "VeHamTheoX_code.typ"

== Hình chụp và kiểm tra kết quả

Mở `VeHamTheoX` trong App Designer, chọn `Run` rồi nhấn nút *Vẽ tín hiệu*. Với biểu thức mặc định, đường bắt đầu ở biên độ 1 và kết thúc gần $-1.798$ tại 5 s. Các giá trị này khớp với phép thế tại hai đầu khoảng.

#hinh(
  image("assets/ve_ham_theo_x.png", width: 100%),
  [Giao diện vẽ $g(x)=sin(x)+cos(2x)$ trên khoảng 0 đến 5 s với $f_s=1000$ Hz.],
)

Phép thử với `x.^2-2.*x+1` cho cùng vectơ với phép tính $(x-1)^2$ tại từng mốc. Trường hợp nhập hằng số 3 cho đường nằm ngang. Với `sin(` hoặc `1./x`, ứng dụng mở hộp thoại và giữ kết quả hợp lệ trước đó. Biểu thức thứ nhất thiếu ngoặc đóng, còn biểu thức thứ hai không hữu hạn tại mẫu $x_0=0$. Các phép thử được thực hiện trên MATLAB R2025b.


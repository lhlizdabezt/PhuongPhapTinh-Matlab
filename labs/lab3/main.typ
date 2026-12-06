#import "../style.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(3, "TÍNH GẦN ĐÚNG NGHIỆM PHƯƠNG TRÌNH")

= Bài tập 1. Tạo hàm từ biểu thức symbolic

== Trả lời câu hỏi – dữ kiện

Theo _Giáo trình thực hành Phương pháp tính 2026_ (trang 24), tạo biểu thức bằng `syms`, chuyển sang hàm bằng `matlabFunction` và tính giá trị tại $x=2$:

$ f(x)=x^2-2 sin(x)+1/2. $

== Lời giải từng bước

*Bước 1 — Khai báo biến và biểu thức.* `syms x` tạo biến symbolic; biểu thức `fx` lưu dạng đại số, chưa phải hàm tính số. Hệ số $1/2$ được giữ chính xác bằng `sym(1)/2`.

*Bước 2 — Chuyển sang hàm.* `fxi = matlabFunction(fx)` tạo hàm nhận giá trị số của $x$; sau đó gọi `fxi(2)`. Góc của `sin` được tính theo radian.

*Bước 3 — Thay số và tính.*

$ f(2)=2^2-2 sin(2)+1/2=9/2-2 sin(2). $
$ sin(2) approx 0","909297426826. $
$ f(2) approx 4","5-2 times 0","909297426826=2","681405146349. $

Giá trị hàm cần tìm là *2,681405146349*. Đây là bài tính giá trị hàm tại một điểm, chưa phải bài tìm nghiệm của phương trình.

== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `bai1_symbol.m`, dòng 1–6.
  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  syms x;
  fx = x^2-2*sin(x)+sym(1)/2;
  fxi = matlabFunction(fx);
  gia_tri = fxi(2);
  fprintf('f(2) = %.12f\n',gia_tri);
  ```
]

#explanation((
  (1, "Xóa biến, làm sạch cửa sổ lệnh và đóng hình cũ."),
  (2, "Khai báo biến symbolic x để tạo biểu thức đại số."),
  (3, "Tạo đúng biểu thức đề bài; sym(1)/2 giữ hệ số hữu tỉ."),
  (4, "Chuyển biểu thức symbolic thành hàm tính số."),
  (5, "Gọi hàm tại x = 2 và lưu giá trị trả về."),
  (6, "In kết quả với 12 chữ số sau dấu thập phân."),
))

== Kiểm tra kết quả

Giá trị MATLAB trả về trùng với phép thay số $9/2-2 sin(2)$ trong độ chính xác tính toán số thực. Cách dùng `@(x)` và `str2func` cũng được giáo trình giới thiệu, nhưng bài này thực hiện đúng yêu cầu chuyển từ biểu thức symbolic.

#pagebreak()
= Bài tập 2. Xây dựng bốn hàm tìm nghiệm

== Giao diện và quy ước tính

Giáo trình (trang 22–25) yêu cầu bốn hàm với hai đầu ra: xấp xỉ nghiệm và số lần lặp. Trong mã bài làm, `fx` và `fp` là biểu thức symbolic theo cùng biến `x`; `a < b`, `saiso > 0`. Các hàm chuyển biểu thức thành hàm tính số bằng `matlabFunction`; tiếp tuyến dùng thêm `diff` để lấy hai đạo hàm.

Một lần lặp được đếm khi thực hiện một công thức cập nhật: lấy trung điểm, áp dụng hàm lặp, dựng tiếp tuyến hoặc dựng dây cung. Kiểm tra dữ kiện và chọn xấp xỉ đầu không cộng vào `n`. Nếu xấp xỉ đầu đã là nghiệm đúng thì trả về `n = 0`; nếu gặp nghiệm ở trung điểm đầu tiên thì chia đôi trả về `n = 1`.

Bốn số được in ở mỗi bước lần lượt là `n`, xấp xỉ, giá trị hàm và đại lượng dùng để dừng. Giới hạn 1000 bước chỉ ngăn chương trình chạy không kết thúc; nếu vượt giới hạn, hàm báo lỗi và không trả kết quả như thể đã hội tụ.

== Phương pháp chia đôi

*Bước 1 — Kiểm tra khoảng.* Với $f$ liên tục và $f(a)f(b)<0$, khoảng chứa ít nhất một nghiệm. Nếu một đầu là nghiệm đúng thì trả về ngay.

*Bước 2 — Tính trung điểm và chọn đoạn.* Theo lưu đồ ở trang 22:

$ c_n=(a_(n-1)+b_(n-1))/2. $

Nếu $f(a_(n-1))f(c_n)<0$ thì thay $b$ bằng $c_n$; nếu không thì thay $a$ bằng $c_n$. Trường hợp $f(c_n)=0$ được kiểm tra riêng trước khi chọn đoạn.

*Bước 3 — Kiểm tra độ rộng sau khi cập nhật.*

$ e_n=b_n-a_n=(b_0-a_0)/2^n<epsilon. $

Hàm trả về trung điểm vừa tính, đúng tên đầu ra `c` của đề. Điểm này là một đầu của đoạn mới nên có $abs(c_n-alpha)<=b_n-a_n<epsilon$. Lưu đồ trả về đầu trái; cả hai cách trả đều nằm trong đoạn đã đạt yêu cầu, nhưng có thể cho số xấp xỉ khác nhau.

=== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `chiadoi.m`, dòng 1–12.
  #codly-offset(offset: 0)
  ```matlab
  function [c,n] = chiadoi(fx,a,b,saiso)
  f = matlabFunction(fx);
  if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
  fa = f(a); fb = f(b); n = 0;
  if fa == 0, c = a; return; end
  if fb == 0, c = b; return; end
  if fa*fb > 0, error('Hai đầu khoảng không đổi dấu.'); end
  for n = 1:1000
      c = (a+b)/2;
      fc = f(c);
      if fc == 0
          e = 0;
  ```
]

#explanation((
  (1, "Khai báo đúng giao diện; c là xấp xỉ, n là số lần chia đôi."),
  (2, "Chuyển biểu thức fx thành hàm f để tính số."),
  (3, "Kiểm tra thứ tự hai đầu khoảng và sai số dương."),
  (4, "Tính giá trị hai đầu; khởi tạo bộ đếm bằng 0."),
  (5, "Nếu đầu trái là nghiệm đúng thì trả về ngay."),
  (6, "Nếu đầu phải là nghiệm đúng thì trả về ngay."),
  (7, "Báo lỗi khi hai đầu cùng dấu và đều khác 0."),
  (8, "Thực hiện tối đa 1000 lần tính trung điểm."),
  (9, "Tính trung điểm của khoảng đang chứa nghiệm."),
  (10, "Tính giá trị hàm tại trung điểm."),
  (11, "Xét trường hợp trung điểm chính là nghiệm."),
  (12, "Đặt e bằng 0 để kết thúc ngay khi có nghiệm đúng."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `chiadoi.m`, dòng 13–22.
  #codly-offset(offset: 12)
  ```matlab
      elseif fa*fc < 0
          b = c; fb = fc; e = b-a;
      else
          a = c; fa = fc; e = b-a;
      end
      fprintf('%d %.16e %.16e %.16e\n',n,c,fc,e);
      if e < saiso, return; end
  end
  error('Vượt giới hạn 1000 lần lặp.');
  end
  ```
]

#explanation((
  (13, "Kiểm tra hai đầu đoạn trái có trái dấu hay không."),
  (14, "Giữ đoạn trái; tính lại độ rộng khoảng còn giữ."),
  (15, "Chọn nhánh còn lại khi đoạn trái không đổi dấu."),
  (16, "Giữ đoạn phải; cập nhật giá trị hàm ở đầu trái."),
  (17, "Kết thúc bước chọn nửa khoảng chứa nghiệm."),
  (18, "In n, trung điểm, giá trị hàm và độ rộng khoảng mới."),
  (19, "Trả về khi độ rộng nhỏ hơn sai số cho phép."),
  (20, "Kết thúc một vòng lặp chia đôi."),
  (21, "Báo lỗi nếu vượt giới hạn mà chưa đạt điều kiện dừng."),
  (22, "Kết thúc định nghĩa hàm chia đôi."),
))

== Phương pháp lặp

*Bước 1 — Chuyển phương trình sang dạng điểm bất động.* Chọn $phi$ sao cho $f(x)=0$ tương đương $x=phi(x)$; kiểm tra tính hội tụ của lựa chọn đó trong từng bài.

*Bước 2 — Chọn xấp xỉ đầu.* Lấy trung điểm của khoảng ban đầu, tương ứng thao tác chia đôi đầu tiên:

$ x_0=(a+b)/2. $

*Bước 3 — Cập nhật và dừng theo giáo trình.*

$ x_n=phi(x_(n-1)), quad abs(x_n-x_(n-1))<epsilon. $

Chênh lệch hai bước là tiêu chuẩn dừng của thuật toán; không đồng nhất nó với sai số thật $abs(x_n-alpha)$. Báo cáo sẽ đối chiếu thêm nghiệm để kiểm tra yêu cầu sai số của đề.

=== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `lap.m`, dòng 1–12.
  #codly-offset(offset: 0)
  ```matlab
  function [x1,n] = lap(fx,fp,a,b,saiso)
  f = matlabFunction(fx); phi = matlabFunction(fp);
  if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
  if f(a)*f(b) > 0, error('Hai đầu khoảng không đổi dấu.'); end
  x0 = (a+b)/2; n = 0; x1 = x0;
  if f(x0) == 0, return; end
  for n = 1:1000
      x1 = phi(x0);
      e = abs(x1-x0);
      fprintf('%d %.16e %.16e %.16e\n',n,x1,f(x1),e);
      if e < saiso || f(x1) == 0, return; end
      x0 = x1;
  ```
]

#explanation((
  (1, "Khai báo hàm lặp với fx, fp và khoảng ban đầu."),
  (2, "Chuyển fx thành f, fp thành hàm lặp phi."),
  (3, "Kiểm tra khoảng và sai số trước khi tính."),
  (4, "Kiểm tra đổi dấu của hàm cần tìm nghiệm ở hai đầu."),
  (5, "Lấy trung điểm đầu tiên; khởi tạo n và biến kết quả."),
  (6, "Nếu trung điểm là nghiệm đúng thì không cần lặp."),
  (7, "Thực hiện tối đa 1000 phép cập nhật xấp xỉ."),
  (8, "Áp dụng công thức x1 = phi(x0) của giáo trình."),
  (9, "Tính chênh lệch tuyệt đối giữa hai xấp xỉ liên tiếp."),
  (10, "In số lần lặp, xấp xỉ, giá trị hàm và chênh lệch."),
  (11, "Dừng khi đạt sai số bước lặp hoặc gặp nghiệm đúng."),
  (12, "Lưu xấp xỉ mới làm đầu vào của bước tiếp theo."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `lap.m`, dòng 13–15.
  #codly-offset(offset: 12)
  ```matlab
  end
  error('Vượt giới hạn 1000 lần lặp.');
  end
  ```
]

#explanation((
  (13, "Kết thúc một phép cập nhật của phương pháp lặp."),
  (14, "Báo lỗi nếu chuỗi chưa dừng trong giới hạn cho phép."),
  (15, "Kết thúc định nghĩa hàm lặp."),
))

== Phương pháp tiếp tuyến

*Bước 1 — Chọn điểm đầu theo giáo trình.* Ưu tiên $x_0=b$ nếu $f(b)f''(b)>0$, nếu không thì xét $x_0=a$ với cùng điều kiện. Khi cả hai đầu không đạt, chỉ chấp nhận trung điểm nếu nó là nghiệm đúng; trường hợp khác báo lỗi để người dùng thu hẹp khoảng và kiểm tra lại.

*Bước 2 — Lấy đạo hàm và cập nhật.*

$ x_n=x_(n-1)-f(x_(n-1))/f'(x_(n-1)). $

Mẫu số phải khác 0. Điều kiện chọn điểm đầu được kiểm tra cùng hình dạng của hàm ở phần áp dụng; một kiểm tra dấu tại đầu khoảng không thay thế mọi điều kiện hội tụ trên cả khoảng.

*Bước 3 — Dừng.* Theo trang 23, dừng khi $abs(x_n-x_(n-1))<epsilon$ hoặc khi đã gặp nghiệm đúng. Mã không thay bước Newton bằng chia đôi; trung điểm chỉ dùng để nhận biết nghiệm đúng ở khâu khởi tạo của ý c.

=== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `tieptuyen.m`, dòng 1–12.
  #codly-offset(offset: 0)
  ```matlab
  function [x1,n] = tieptuyen(fx,a,b,saiso)
  syms x;
  f = matlabFunction(fx);
  df = matlabFunction(diff(fx,x));
  ddf = matlabFunction(diff(fx,x,2));
  if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
  fa = f(a); fb = f(b); n = 0;
  if fa == 0, x1 = a; return; end
  if fb == 0, x1 = b; return; end
  if fa*fb > 0, error('Hai đầu khoảng không đổi dấu.'); end
  if fb*ddf(b) > 0
      x0 = b;
  ```
]

#explanation((
  (1, "Khai báo đúng giao diện tiếp tuyến của đề bài."),
  (2, "Khai báo biến x dùng để lấy đạo hàm symbolic."),
  (3, "Chuyển biểu thức fx thành hàm tính số f."),
  (4, "Lấy đạo hàm bậc nhất rồi chuyển thành hàm df."),
  (5, "Lấy đạo hàm bậc hai rồi chuyển thành hàm ddf."),
  (6, "Kiểm tra khoảng ban đầu và sai số dương."),
  (7, "Tính hai giá trị đầu khoảng; khởi tạo n = 0."),
  (8, "Trả về đầu trái nếu đó là nghiệm đúng."),
  (9, "Trả về đầu phải nếu đó là nghiệm đúng."),
  (10, "Báo lỗi khi khoảng không có đổi dấu ở hai đầu."),
  (11, "Ưu tiên đầu phải nếu tích f(b) và đạo hàm bậc hai tại b dương."),
  (12, "Chọn đầu phải làm xấp xỉ ban đầu."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `tieptuyen.m`, dòng 13–24.
  #codly-offset(offset: 12)
  ```matlab
  elseif fa*ddf(a) > 0
      x0 = a;
  else
      x0 = (a+b)/2;
      if f(x0) ~= 0, error('Cần thu hẹp khoảng để chọn x0.'); end
  end
  x1 = x0;
  if f(x0) == 0, return; end
  for n = 1:1000
      d = df(x0);
      if d == 0, error('Đạo hàm bằng 0 tại xấp xỉ đang xét.'); end
      x1 = x0-f(x0)/d;
  ```
]

#explanation((
  (13, "Nếu đầu phải không đạt, kiểm tra đầu trái."),
  (14, "Chọn đầu trái khi thỏa điều kiện giáo trình."),
  (15, "Xét trường hợp cả hai đầu đều chưa phù hợp."),
  (16, "Tính trung điểm để kiểm tra nghiệm đúng."),
  (17, "Báo lỗi nếu trung điểm không phải nghiệm; cần thu hẹp khoảng."),
  (18, "Kết thúc phần chọn xấp xỉ đầu."),
  (19, "Khởi tạo biến kết quả bằng xấp xỉ đầu đã chọn."),
  (20, "Nếu đã có nghiệm đúng thì trả về với n = 0."),
  (21, "Lặp tối đa 1000 phép cập nhật Newton."),
  (22, "Tính đạo hàm tại xấp xỉ đang xét."),
  (23, "Ngăn phép chia cho 0 khi đạo hàm bằng 0."),
  (24, "Tính giao điểm của tiếp tuyến với trục hoành."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `tieptuyen.m`, dòng 25–31.
  #codly-offset(offset: 24)
  ```matlab
      e = abs(x1-x0);
      fprintf('%d %.16e %.16e %.16e\n',n,x1,f(x1),e);
      if e < saiso || f(x1) == 0, return; end
      x0 = x1;
  end
  error('Vượt giới hạn 1000 lần lặp.');
  end
  ```
]

#explanation((
  (25, "Tính độ chênh lệch hai xấp xỉ liên tiếp."),
  (26, "In số bước, xấp xỉ, giá trị hàm và chênh lệch."),
  (27, "Dừng khi đạt tiêu chuẩn hoặc gặp nghiệm đúng."),
  (28, "Dùng xấp xỉ mới cho tiếp tuyến kế tiếp."),
  (29, "Kết thúc một phép cập nhật Newton."),
  (30, "Báo lỗi nếu chưa dừng sau giới hạn số bước."),
  (31, "Kết thúc định nghĩa hàm tiếp tuyến."),
))

== Phương pháp dây cung

*Bước 1 — Dựng dây qua hai đầu đang đổi dấu.* Giao điểm với trục hoành được tính đúng công thức ở trang 23:

$ c_n=(a f(b)-b f(a))/(f(b)-f(a)). $

*Bước 2 — Giữ đoạn đổi dấu.* Nếu $f(a)f(c_n)<0$ thì thay $b$ bằng $c_n$, nếu không thì thay $a$ bằng $c_n$. Đây là dây cung giữ khoảng chứa nghiệm; không thay hai đầu bằng hai xấp xỉ gần nhất một cách tùy ý.

*Bước 3 — Dừng theo trang 24.*

$ abs(c_n-c_(n-1))<epsilon. $

Ở lần dựng dây thứ nhất chưa có giao điểm trước đó; mã đặt `e = Inf` để chưa xét điều kiện chênh lệch. Từ lần thứ hai mới so sánh hai giao điểm. Nếu $f(c_n)=0$ thì dừng ngay. Vì một đầu khoảng có thể giữ cố định, không dùng độ rộng đoạn làm điều kiện dừng cho phương pháp dây cung.

=== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `daycung.m`, dòng 1–12.
  #codly-offset(offset: 0)
  ```matlab
  function [x1,n] = daycung(fx,a,b,saiso)
  f = matlabFunction(fx);
  if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
  fa = f(a); fb = f(b); n = 0;
  if fa == 0, x1 = a; return; end
  if fb == 0, x1 = b; return; end
  if fa*fb > 0, error('Hai đầu khoảng không đổi dấu.'); end
  x0 = a;
  for n = 1:1000
      x1 = (a*fb-b*fa)/(fb-fa);
      fc = f(x1);
      if n == 1, e = Inf; else, e = abs(x1-x0); end
  ```
]

#explanation((
  (1, "Khai báo đúng giao diện phương pháp dây cung."),
  (2, "Chuyển fx thành hàm tính số f."),
  (3, "Kiểm tra khoảng và sai số cho phép."),
  (4, "Tính hai giá trị đầu khoảng; đặt n = 0."),
  (5, "Trả về đầu trái nếu gặp nghiệm đúng."),
  (6, "Trả về đầu phải nếu gặp nghiệm đúng."),
  (7, "Kiểm tra điều kiện hai đầu trái dấu."),
  (8, "Khởi tạo biến lưu xấp xỉ cũ; chưa dùng để dừng bước 1."),
  (9, "Lặp tối đa 1000 lần lấy giao điểm dây cung."),
  (10, "Tính giao điểm với trục hoành theo công thức giáo trình."),
  (11, "Tính giá trị hàm tại giao điểm mới."),
  (12, "Bước 1 chưa có hai giao điểm; từ bước 2 tính chênh lệch."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `daycung.m`, dòng 13–24.
  #codly-offset(offset: 12)
  ```matlab
      if fc == 0, e = 0; end
      fprintf('%d %.16e %.16e %.16e\n',n,x1,fc,e);
      if e < saiso, return; end
      if fa*fc < 0
          b = x1; fb = fc;
      else
          a = x1; fa = fc;
      end
      x0 = x1;
  end
  error('Vượt giới hạn 1000 lần lặp.');
  end
  ```
]

#explanation((
  (13, "Nếu gặp nghiệm đúng, đặt e = 0 để dừng ngay."),
  (14, "In số bước, giao điểm, giá trị hàm và chênh lệch."),
  (15, "Trả về khi chênh lệch nhỏ hơn sai số cho phép."),
  (16, "Xét dấu ở đầu trái và giao điểm vừa tính."),
  (17, "Giữ đoạn trái khi nó đổi dấu."),
  (18, "Chọn nhánh còn lại nếu đoạn trái không đổi dấu."),
  (19, "Giữ đoạn phải và cập nhật giá trị hàm đầu trái."),
  (20, "Kết thúc việc chọn đoạn còn chứa nghiệm."),
  (21, "Lưu giao điểm để so sánh với bước tiếp theo."),
  (22, "Kết thúc một bước dây cung."),
  (23, "Báo lỗi khi đạt giới hạn mà chưa thỏa điều kiện dừng."),
  (24, "Kết thúc định nghĩa hàm dây cung."),
))

#pagebreak()
= Bài tập 2, ý a. Khoảng phân li [-1; 2]

== Trả lời câu hỏi – dữ kiện

Tìm nghiệm gần đúng của $x-sin(x)=0","25$ trên $[-1;2]$, sai số không lớn hơn $0","005$; xác định phương pháp có số lần lặp nhiều nhất.

== Lời giải từng bước

*Bước 1 — Đưa về dạng chuẩn và kiểm tra dấu.*

$ f(x)=x-sin(x)-1/4. $
$ f(-1)=-1+sin(1)-1/4 approx -0","408529015192<0. $
$ f(2)=2-sin(2)-1/4 approx 0","840702573174>0. $

Hàm liên tục và hai đầu trái dấu. Ta còn có $f(1) approx -0","091470984808<0$, nên nghiệm cần tìm nằm trong $[1;2]$.

*Bước 2 — Chia đôi.* Trung điểm đầu tiên và đoạn được giữ là:

$ c_1=(-1+2)/2=0","5, quad f(c_1) approx -0","229425538604. $

Vì $f(-1)$ và $f(c_1)$ cùng âm, giữ $[0","5;2]$. Sau $n$ lần chia, độ rộng là $3/2^n$. Hai bước cuối cho:

$ 3/2^9=0","005859375>0","005, quad 3/2^10=0","0029296875<0","005. $

Vì không gặp nghiệm đúng trước đó, chia đôi cần *10 lần* và trả về $c_(10)=1","1708984375$.

*Bước 3 — Chọn hàm lặp và tính.*

$ x=sin(x)+1/4, quad phi(x)=sin(x)+1/4, quad x_0=0","5. $
$ x_1=sin(0","5)+1/4 approx 0","729425538604. $

Không khẳng định hàm lặp co trên toàn khoảng $[-1;2]$, vì $abs(phi'(0))=1$. Với điểm đầu đã chọn, sau ba bước có $x_3 approx 1","043440746459$, thuộc $[1;1","25]$. Trên đoạn này:

$ phi([1;1","25])=[sin(1)+1/4;sin(1","25)+1/4] subset [1;1","25], $
$ abs(phi'(x))=abs(cos(x))<=cos(1) approx 0","540302305868<1. $

Các bước tiếp theo nằm trong đoạn ổn định và chênh lệch giảm. Ở bước 7, chênh lệch khoảng $0","005748659623$ còn lớn hơn ngưỡng; bước 8 giảm còn $0","002271250861$, nên dừng với *8 lần lặp*.

*Bước 4 — Tiếp tuyến.*

$ f'(x)=1-cos(x), quad f''(x)=sin(x). $

Chọn $x_0=2$ vì $f(2)>0$ và $sin(2)>0$. Trên $[1;2]$, đạo hàm bậc nhất dương và đạo hàm bậc hai dương, phù hợp với việc tiến từ đầu phải về nghiệm.

$ x_1=2-(2-sin(2)-1/4)/(1-cos(2)) approx 1","406345054427. $

Tại bước 4, $abs(x_4-x_3) approx 0","000743698160<0","005$, nên nhận $x_4 approx 1","171230069558$ với *4 lần lặp*. Dù đầu trái cũng có thể thỏa tích dấu tại điểm đó, báo cáo dùng đầu phải để giữ cách chọn rõ ràng trên đoạn có độ cong không đổi.

*Bước 5 — Dây cung.*

$ c_1=((-1)f(2)-2 f(-1))/(f(2)-f(-1)) approx -0","018927269379. $

Giữ đoạn từ giao điểm này đến 2 vì $f(c_1)<0<f(2)$. Từ bước 2 tính chênh lệch các giao điểm. Bước 8 còn $0","007675823355>0","005$; bước 9 còn $0","003075352628<0","005$. Kết quả là $c_9 approx 1","169191895371$ với *9 lần dựng dây*.

== Bảng các bước lặp

Trong bảng chia đôi, cột cuối là độ rộng sau khi chọn nửa khoảng. Với ba phương pháp còn lại, cột cuối là chênh lệch xấp xỉ. Dòng “Chưa xét” ở dây cung không phải sai số số học vô hạn; nó chỉ đánh dấu bước đầu chưa có giao điểm trước để so sánh.

=== Chia đôi

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$b_n-a_n$*]),
    [1], [0,500000000], [1,500000000],
    [2], [1,250000000], [0,750000000],
    [3], [0,875000000], [0,375000000],
    [4], [1,062500000], [0,187500000],
    [5], [1,156250000], [0,093750000],
    [6], [1,203125000], [0,046875000],
    [7], [1,179687500], [0,023437500],
    [8], [1,167968750], [0,011718750],
    [9], [1,173828125], [0,005859375],
    [10], [1,170898438], [0,002929688],
  ),
  caption: [Diễn biến chia đôi, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Phương pháp lặp

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [0,729425539], [0,229425539],
    [2], [0,916441451], [0,187015912],
    [3], [1,043440746], [0,126999295],
    [4], [1,114140894], [0,070700148],
    [5], [1,147532298], [0,033391403],
    [6], [1,161753137], [0,014220839],
    [7], [1,167501796], [0,005748660],
    [8], [1,169773047], [0,002271251],
  ),
  caption: [Diễn biến phương pháp lặp, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Tiếp tuyến

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [1,406345054], [0,593654946],
    [2], [1,203261283], [0,203083771],
    [3], [1,171973768], [0,031287515],
    [4], [1,171230070], [0,000743698],
  ),
  caption: [Diễn biến tiếp tuyến, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Dây cung

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [-0,018927269], [Chưa xét],
    [2], [0,443832779], [0,462760049],
    [3], [0,784441521], [0,340608741],
    [4], [0,990883617], [0,206442096],
    [5], [1,093944179], [0,103060562],
    [6], [1,139492453], [0,045548274],
    [7], [1,158440719], [0,018948267],
    [8], [1,166116543], [0,007675823],
    [9], [1,169191895], [0,003075353],
  ),
  caption: [Diễn biến dây cung, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

== Kết quả và trả lời câu hỏi

Để đối chiếu sai số thật, dùng chính hàm chia đôi với ngưỡng $10^(-13)$, nhận được $alpha_("kt") approx 1","171229652502$. Đây là nghiệm kiểm tra số, có sai lệch nhỏ hơn độ rộng đoạn kết thúc; không thay thế bốn phương pháp đang được so sánh. Cột cuối ghi $abs(x-alpha_("kt"))$, làm tròn theo số chữ số hiển thị.

#figure(
  table(
    columns: (1fr, 1.4fr, 0.35fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương pháp*], [*Xấp xỉ*], [*$n$*], [*Sai lệch đối chiếu*]),
    [Chia đôi], [1,170898438], [10], [0,000331215],
    [Lặp], [1,169773047], [8], [0,001456605],
    [Tiếp tuyến], [1,171230070], [4], [$4","170561 times 10^(-7)$],
    [Dây cung], [1,169191895], [9], [0,002037757],
  ),
  caption: [Kết quả ý a với khoảng [-1; 2]],
  supplement: [Bảng],
)

*Chia đôi có số lần lặp nhiều nhất: 10 lần*, so với dây cung 9, lặp 8 và tiếp tuyến 4. Với độ rộng ban đầu 3, chia đôi giảm độ rộng theo hệ số cố định 1/2 và phải đạt ngưỡng theo cả khoảng. Ba phương pháp còn lại dừng theo chênh lệch hai xấp xỉ, nên việc so sánh số bước phải kèm quy ước và tiêu chuẩn dừng này. Cả bốn sai lệch đối chiếu đều nhỏ hơn $0","005$.

== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `bai2a.m`, dòng 1–12.
  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  syms x;
  fx = x-sin(x)-sym(1)/4;
  fp = sin(x)+sym(1)/4;
  a = -1; b = 2; saiso = 0.005;
  [r1,n1] = chiadoi(fx,a,b,saiso);
  [r2,n2] = lap(fx,fp,a,b,saiso);
  [r3,n3] = tieptuyen(fx,a,b,saiso);
  [r4,n4] = daycung(fx,a,b,saiso);
  disp([r1,n1; r2,n2; r3,n3; r4,n4]);
  t = -1:0.005:2;
  f = matlabFunction(fx);
  ```
]

#explanation((
  (1, "Chuẩn bị môi trường làm việc mới cho ý a."),
  (2, "Khai báo biến symbolic x."),
  (3, "Đưa phương trình đề bài về fx = 0."),
  (4, "Khai báo hàm lặp phi(x) = sin(x) + 1/4."),
  (5, "Nhập khoảng [-1, 2] và sai số 0,005."),
  (6, "Gọi chia đôi; nhận xấp xỉ và số lần lặp."),
  (7, "Gọi phương pháp lặp với biểu thức fp đã chọn."),
  (8, "Gọi phương pháp tiếp tuyến với cùng dữ kiện."),
  (9, "Gọi phương pháp dây cung với cùng dữ kiện."),
  (10, "In bảng xấp xỉ và số lần lặp theo thứ tự bốn phương pháp."),
  (11, "Tạo lưới x để minh họa hàm trên khoảng ban đầu."),
  (12, "Chuyển biểu thức fx thành hàm dùng để vẽ."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `bai2a.m`, dòng 13–19.
  #codly-offset(offset: 12)
  ```matlab
  figure(1); plot(t,f(t),'b-'); grid on; hold on;
  plot([a b],[0 0],'k-');
  plot(r3,f(r3),'ro');
  xlabel('x'); ylabel('f(x)');
  title('Đồ thị hàm số ở ý a và ý b');
  legend('f(x)','Trục hoành','Nghiệm gần đúng','Location','northwest');
  print(gcf,'lab3_bai2ab.png','-dpng','-r180');
  ```
]

#explanation((
  (13, "Mở hình, vẽ hàm, bật lưới và giữ hệ trục."),
  (14, "Vẽ trục hoành bằng đoạn thẳng có tung độ 0."),
  (15, "Đánh dấu xấp xỉ Newton trên đồ thị hàm."),
  (16, "Ghi tên hai trục của hình."),
  (17, "Đặt tiêu đề đồ thị cho ý a và ý b."),
  (18, "Thêm chú giải hàm, trục hoành và điểm nghiệm."),
  (19, "Xuất hình PNG với độ phân giải 180 dpi."),
))

== Hình kết quả minh họa

#picture(
  "lab3_bai2ab.png",
  [Hàm số ở ý a và ý b trên khoảng [-1; 2]; điểm đỏ là xấp xỉ tiếp tuyến, xuất từ MATLAB],
)

#pagebreak()
= Bài tập 2, ý b. Khoảng phân li [1; 2]

== Trả lời câu hỏi – dữ kiện

Giữ nguyên phương trình, hàm lặp và ngưỡng $epsilon=0","005$; đổi khoảng phân li thành $[1;2]$. Xác định phương pháp có số lần lặp ít nhất.

== Lời giải từng bước

*Bước 1 — Kiểm tra khoảng mới.* $f(1) approx -0","091470984808<0<f(2)$, nên đoạn mới vẫn chứa nghiệm đang xét.

*Bước 2 — Chia đôi.*

$ c_1=(1+2)/2=1","5, quad f(c_1) approx 0","252505013395>0. $

Giữ $[1;1","5]$. Độ rộng ban đầu giảm từ 3 xuống 1, do đó:

$ 1/2^7=0","0078125>0","005, quad 1/2^8=0","00390625<0","005. $

Sau *8 lần chia đôi*, nhận $c_8=1","16796875$.

*Bước 3 — Phương pháp lặp.* Lấy trung điểm $x_0=1","5$:

$ x_1=sin(1","5)+1/4 approx 1","247494986604. $

Ngay bước đầu, xấp xỉ đã thuộc đoạn ổn định $[1;1","25]$ đã kiểm tra ở ý a. Bước 4 còn chênh lệch $0","006250638144>0","005$; bước 5 còn $0","002391089107<0","005$. Nhận $x_5 approx 1","172740604057$ sau *5 lần lặp*.

*Bước 4 — Tiếp tuyến.* Vẫn chọn $x_0=2$ như ý a. Công thức cập nhật và mọi xấp xỉ Newton đều giữ nguyên; kết quả vẫn là $x_4 approx 1","171230069558$ với *4 lần lặp*.

*Bước 5 — Dây cung.*

$ c_1=(1 f(2)-2 f(1))/(f(2)-f(1)) approx 1","098126560258. $

Giao điểm đầu đã gần nghiệm hơn trường hợp ý a. Sau bước 4, chênh lệch $0","007243984757$ còn lớn hơn ngưỡng; bước 5 giảm xuống $0","002901117709$. Nhận $c_5 approx 1","169307729749$ sau *5 lần dựng dây*.

== Bảng các bước lặp

=== Chia đôi

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$b_n-a_n$*]),
    [1], [1,500000000], [0,500000000],
    [2], [1,250000000], [0,250000000],
    [3], [1,125000000], [0,125000000],
    [4], [1,187500000], [0,062500000],
    [5], [1,156250000], [0,031250000],
    [6], [1,171875000], [0,015625000],
    [7], [1,164062500], [0,007812500],
    [8], [1,167968750], [0,003906250],
  ),
  caption: [Diễn biến chia đôi, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Phương pháp lặp

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [1,247494987], [0,252505013],
    [2], [1,198191756], [0,049303231],
    [3], [1,181382331], [0,016809425],
    [4], [1,175131693], [0,006250638],
    [5], [1,172740604], [0,002391089],
  ),
  caption: [Diễn biến phương pháp lặp, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Tiếp tuyến

Bốn xấp xỉ và chênh lệch của tiếp tuyến trùng từng dòng với bảng ở ý a, vì cùng phương trình và cùng điểm đầu $x_0=2$.

=== Dây cung

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [1,098126560], [Chưa xét],
    [2], [1,141261954], [0,043135394],
    [3], [1,159162627], [0,017900673],
    [4], [1,166406612], [0,007243985],
    [5], [1,169307730], [0,002901118],
  ),
  caption: [Diễn biến dây cung, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

== Kết quả và trả lời câu hỏi

Sai lệch được đối chiếu với cùng nghiệm kiểm tra $alpha_("kt") approx 1","171229652502$.

#figure(
  table(
    columns: (1fr, 1.4fr, 0.35fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương pháp*], [*Xấp xỉ*], [*$n$*], [*Sai lệch đối chiếu*]),
    [Chia đôi], [1,167968750], [8], [0,003260903],
    [Lặp], [1,172740604], [5], [0,001510952],
    [Tiếp tuyến], [1,171230070], [4], [$4","170561 times 10^(-7)$],
    [Dây cung], [1,169307730], [5], [0,001921923],
  ),
  caption: [Kết quả ý b với khoảng [1; 2]],
  supplement: [Bảng],
)

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương pháp*], [*$n$ ở ý a*], [*$n$ ở ý b*]),
    [Chia đôi], [10], [8],
    [Lặp], [8], [5],
    [Tiếp tuyến], [4], [4],
    [Dây cung], [9], [5],
  ),
  caption: [Ảnh hưởng của việc thu hẹp khoảng phân li],
  supplement: [Bảng],
)

*Tiếp tuyến có số lần lặp ít nhất: 4 lần.* Lặp và dây cung cùng 5 lần; chia đôi 8 lần. Khoảng mới giúp trung điểm ban đầu của lặp và giao điểm dây cung gần nghiệm hơn. Chia đôi giảm hai bước vì độ rộng ban đầu nhỏ hơn. Tiếp tuyến không đổi số bước vì điểm đầu vẫn là 2.

Các số bước này thuộc đúng cách chọn điểm đầu và tiêu chuẩn dừng đã nêu; chúng không phải thứ tự nhanh chậm cố định cho mọi phương trình. Đếm số bước cũng không đồng nhất với thời gian chạy, vì Newton còn cần tính đạo hàm.

== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `bai2b.m`, dòng 1–10.
  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  syms x;
  fx = x-sin(x)-sym(1)/4;
  fp = sin(x)+sym(1)/4;
  a = 1; b = 2; saiso = 0.005;
  [r1,n1] = chiadoi(fx,a,b,saiso);
  [r2,n2] = lap(fx,fp,a,b,saiso);
  [r3,n3] = tieptuyen(fx,a,b,saiso);
  [r4,n4] = daycung(fx,a,b,saiso);
  disp([r1,n1; r2,n2; r3,n3; r4,n4]);
  ```
]

#explanation((
  (1, "Chuẩn bị môi trường mới cho ý b."),
  (2, "Khai báo biến symbolic x."),
  (3, "Dùng lại phương trình x - sin(x) - 1/4 = 0."),
  (4, "Dùng cùng hàm lặp để phép so sánh có ý nghĩa."),
  (5, "Đổi khoảng thành [1, 2], giữ sai số 0,005."),
  (6, "Tính xấp xỉ bằng chia đôi."),
  (7, "Tính xấp xỉ bằng phương pháp lặp."),
  (8, "Tính xấp xỉ bằng phương pháp tiếp tuyến."),
  (9, "Tính xấp xỉ bằng phương pháp dây cung."),
  (10, "In kết quả và số lần lặp của cả bốn phương pháp."),
))

#pagebreak()
= Bài tập 2, ý c. Hai khoảng phân li của phương trình thứ hai

== Trả lời câu hỏi – dữ kiện

Tìm nghiệm gần đúng bằng chia đôi, dây cung và tiếp tuyến cho:

$ g(x)=x^2-sin(pi x)=0, quad epsilon=5 times 10^(-5). $

Hai khoảng lần lượt là $[-0","5;0","5]$ và $[-0","05;0","5]$. Giáo trình không yêu cầu phương pháp lặp ở ý này.

== Lời giải từng bước – nhận biết nghiệm và đạo hàm

*Bước 1 — Kiểm tra nghiệm đúng.*

$ g(0)=0^2-sin(0)=0. $

Cả hai khoảng đều chứa nghiệm $alpha=0$, nên có thể tính sai số thật trực tiếp bằng $abs(x)$, không cần dùng nghiệm kiểm tra số của ý a và b.

*Bước 2 — Lấy đạo hàm dùng cho tiếp tuyến.*

$ g'(x)=2x-pi cos(pi x), quad g''(x)=2+pi^2 sin(pi x). $

*Bước 3 — Kiểm tra dấu tại hai đầu.*

$ g(-0","5)=1","25>0, quad g(0","5)=-0","75<0. $
$ g(-0","05)=0","0025+sin(0","05 pi) approx 0","158934465040>0. $

Hai khoảng đều đổi dấu, nhưng vị trí trung điểm và khả năng chọn điểm đầu Newton khác nhau.

== Trường hợp thứ nhất: [-0,5; 0,5]

*Bước 1 — Chia đôi.*

$ c_1=(-0","5+0","5)/2=0, quad g(c_1)=0. $

Gặp nghiệm đúng ngay ở lần lấy trung điểm đầu tiên. Trả về $c=0$ với *1 lần chia đôi*, không cần chờ độ rộng giảm dưới ngưỡng.

*Bước 2 — Dây cung.*

$ c_1=((-0","5)(-0","75)-(0","5)(1","25))/(-0","75-1","25)=0","125. $

Dây cung không đi qua gốc tọa độ vì hai giá trị đầu có độ lớn khác nhau. $g(c_1) approx -0","367058432365$, nên giữ đoạn $[-0","5;0","125]$. Sau 5 lần, nhận $c_5 approx 2","649793237328 times 10^(-8)$ và:

$ abs(c_5-c_4) approx 5","405668797624 times 10^(-6)<5 times 10^(-5). $

*Bước 3 — Tiếp tuyến: kiểm tra điểm đầu trước khi cập nhật.*

$ g(-0","5)g''(-0","5)=(5/4)(2-pi^2)<0, $
$ g(0","5)g''(0","5)=(-3/4)(2+pi^2)<0. $

Cả hai đầu đều không thỏa điều kiện chọn điểm đầu của giáo trình. Mã kiểm tra trung điểm, nhận ra ngay $x_0=0$ là nghiệm đúng và trả về $x=0$, $n=0$. Số 0 này đếm số lần cập nhật Newton; vẫn có bước kiểm tra và chọn điểm đầu. Không dùng nó để kết luận về tốc độ hội tụ Newton.

Không chọn tùy ý đầu phải 0,5. Nếu dùng đầu này thì $g'(0","5)=1$ và bước Newton đầu tiên là:

$ x_1=0","5-(-0","75)/1=1","25. $

Điểm mới ra khỏi khoảng phân li. Đây là lý do phải kiểm tra điều kiện chọn điểm đầu; mã bài làm không thực hiện chuỗi cập nhật từ điểm đầu không phù hợp này.

=== Dây cung trên khoảng đối xứng

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [0,125000000], [Chưa xét],
    [2], [-0,016869654], [0,141869654],
    [3], [0,001106362], [0,017976016],
    [4], [$5","432167 times 10^(-6)$], [0,001100930],
    [5], [$2","649793 times 10^(-8)$], [$5","405669 times 10^(-6)$],
  ),
  caption: [Diễn biến dây cung trên khoảng đối xứng, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Tổng hợp trường hợp thứ nhất

Sai lệch đối chiếu ở đây chính là sai số thật $abs(x-0)$.

#figure(
  table(
    columns: (1fr, 1.4fr, 0.35fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương pháp*], [*Xấp xỉ*], [*$n$*], [*Sai lệch đối chiếu*]),
    [Chia đôi], [0], [1], [0],
    [Tiếp tuyến], [0], [0], [0],
    [Dây cung], [$2","649793 times 10^(-8)$], [5], [$2","649793 times 10^(-8)$],
  ),
  caption: [Kết quả ý c trên khoảng [-0,5; 0,5]],
  supplement: [Bảng],
)

== Trường hợp thứ hai: [-0,05; 0,5]

*Bước 1 — Chia đôi.* Trung điểm đầu tiên không còn là nghiệm đúng:

$ c_1=(-0","05+0","5)/2=0","225, quad g(c_1) approx -0","598823048330. $

Độ rộng ban đầu là 0,55. Hai lần chia cuối cho:

$ 0","55/2^13=6","7138671875 times 10^(-5)>5 times 10^(-5), $
$ 0","55/2^14=3","35693359375 times 10^(-5)<5 times 10^(-5). $

Vì không gặp nghiệm đúng ở các trung điểm, cần *14 lần chia đôi*. Kết quả $c_(14) approx -1","525878906250 times 10^(-5)$ có sai số thật nhỏ hơn ngưỡng.

*Bước 2 — Dây cung.*

$
  c_1=((-0","05)g(0","5)-(0","5)g(-0","05))/(g(0","5)-g(-0","05)) approx 0","046171901423.
$

Đầu trái mới có giá trị hàm nhỏ hơn đầu trái cũ, làm giao điểm đầu tiến gần nghiệm 0. Sau *4 lần dựng dây*, nhận $c_4 approx 9","888266714239 times 10^(-8)$; chênh lệch cuối khoảng $8","373530705754 times 10^(-6)$.

*Bước 3 — Tiếp tuyến.* Đầu phải vẫn không thỏa điều kiện, nhưng đầu trái mới phù hợp:

$
  g(-0","05)>0, quad g''(-0","05)=2-pi^2 sin(0","05 pi) approx 0","456053715357>0.
$

Chọn $x_0=-0","05$. Trên $[-0","05;0]$, $g'$ âm và $g''$ dương, phù hợp với việc tiến từ trái về nghiệm 0. Bước đầu:

$ x_1=-0","05-g(-0","05)/g'(-0","05) approx -0","000378173294. $

Sau ba phép cập nhật, nhận $x_3 approx -6","541894193741 times 10^(-16)$ và $abs(x_3-x_2) approx 4","533428744920 times 10^(-8)<5 times 10^(-5)$. Giá trị rất nhỏ còn lại là kết quả tính số thực; không gọi nó là 0 chính xác.

Các bảng dưới đây ghi toàn bộ xấp xỉ và đại lượng dùng để dừng của ba phương pháp trên khoảng thứ hai.

=== Chia đôi trên khoảng thứ hai

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$b_n-a_n$*]),
    [1], [0,225000000], [0,275000000],
    [2], [0,087500000], [0,137500000],
    [3], [0,018750000], [0,068750000],
    [4], [-0,015625000], [0,034375000],
    [5], [0,001562500], [0,017187500],
    [6], [-0,007031250], [0,008593750],
    [7], [-0,002734375], [0,004296875],
    [8], [-0,000585938], [0,002148438],
    [9], [0,000488281], [0,001074219],
    [10], [-0,000048828], [0,000537109],
    [11], [0,000219727], [0,000268555],
    [12], [0,000085449], [0,000134277],
    [13], [0,000018311], [0,000067139],
    [14], [-0,000015259], [0,000033569],
  ),
  caption: [Diễn biến chia đôi trên khoảng thứ hai, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Dây cung trên khoảng thứ hai

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [0,046171901], [Chưa xét],
    [2], [0,000722221], [0,045449680],
    [3], [$8","472413 times 10^(-6)$], [0,000713749],
    [4], [$9","888267 times 10^(-8)$], [$8","373531 times 10^(-6)$],
  ),
  caption: [Diễn biến dây cung trên khoảng thứ hai, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Tiếp tuyến trên khoảng thứ hai

#figure(
  table(
    columns: (0.45fr, 1.4fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*$n$*], [*$x_n$ hoặc $c_n$*], [*$abs(x_n-x_(n-1))$*]),
    [1], [-0,000378173], [0,049621827],
    [2], [$-4","533429 times 10^(-8)$], [0,000378128],
    [3], [$-6","541894 times 10^(-16)$], [$4","533429 times 10^(-8)$],
  ),
  caption: [Diễn biến tiếp tuyến trên khoảng thứ hai, lấy từ kết quả MATLAB],
  supplement: [Bảng],
)

=== Tổng hợp trường hợp thứ hai

#figure(
  table(
    columns: (1fr, 1.4fr, 0.35fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương pháp*], [*Xấp xỉ*], [*$n$*], [*Sai lệch đối chiếu*]),
    [Chia đôi], [-0,000015259], [14], [0,000015259],
    [Tiếp tuyến],
    [$-6","541894 times 10^(-16)$],
    [3],
    [$6","541894 times 10^(-16)$],

    [Dây cung], [$9","888267 times 10^(-8)$], [4], [$9","888267 times 10^(-8)$],
  ),
  caption: [Kết quả ý c trên khoảng [-0,05; 0,5]],
  supplement: [Bảng],
)

== Giải thích sự khác biệt giữa hai khoảng

Chia đôi thay đổi từ 1 lên 14 lần dù khoảng thứ hai hẹp hơn. Nguyên nhân là khoảng đối xứng có nghiệm đúng tại trung điểm đầu tiên; lợi thế này mất đi khi thay đầu trái từ −0,5 thành −0,05. Độ rộng nhỏ hơn chỉ giúp giảm số bước theo giới hạn tổng quát khi không xuất hiện nghiệm đúng ở một bước sớm.

Dây cung giảm từ 5 xuống 4 lần vì giao điểm đầu thay từ 0,125 thành khoảng 0,04617, gần nghiệm 0 hơn. Với Newton, khoảng thứ nhất cần nhận biết nghiệm đúng ở trung điểm, còn khoảng thứ hai có đầu trái thỏa điều kiện và thực hiện 3 bước cập nhật. Do cách khởi tạo khác nhau, không so sánh 0 và 3 như hai tốc độ hội tụ của cùng một chuỗi.

Mọi xấp xỉ được nhận ở cả hai trường hợp đều có sai số thật nhỏ hơn $5 times 10^(-5)$. Đặc biệt, tiêu chuẩn dừng theo chênh lệch được kiểm tra riêng với sai số thật $abs(x)$.

== Code bài làm – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `bai2c.m`, dòng 1–12.
  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  syms x;
  fx = x^2-sin(sym(pi)*x);
  khoang = [-0.5 0.5; -0.05 0.5];
  saiso = 5e-5;
  for k = 1:2
      a = khoang(k,1); b = khoang(k,2);
      [r1,n1] = chiadoi(fx,a,b,saiso);
      [r2,n2] = daycung(fx,a,b,saiso);
      [r3,n3] = tieptuyen(fx,a,b,saiso);
      fprintf('Khoảng [%g, %g]\n',a,b);
      disp([r1,n1; r2,n2; r3,n3]);
  ```
]

#explanation((
  (1, "Chuẩn bị môi trường mới cho ý c."),
  (2, "Khai báo biến symbolic x."),
  (3, "Tạo đúng hàm x bình phương trừ sin(pi nhân x)."),
  (4, "Lưu hai khoảng phân li thành hai hàng của ma trận."),
  (5, "Đặt sai số bằng 5 nhân 10 mũ âm 5."),
  (6, "Lần lượt xét hai khoảng của đề."),
  (7, "Lấy hai đầu khoảng ở hàng đang xét."),
  (8, "Tính xấp xỉ và số lần chia đôi."),
  (9, "Tính xấp xỉ và số lần dây cung."),
  (10, "Tính xấp xỉ và số lần tiếp tuyến."),
  (11, "In tên khoảng để phân biệt hai trường hợp."),
  (12, "In ba cặp kết quả theo thứ tự chia đôi, dây cung, tiếp tuyến."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `bai2c.m`, dòng 13–21.
  #codly-offset(offset: 12)
  ```matlab
  end
  t = -0.5:0.001:0.5;
  f = matlabFunction(fx);
  figure(1); plot(t,f(t),'b-'); grid on; hold on;
  plot([-0.5 0.5],[0 0],'k-'); plot(0,0,'ro');
  xlabel('x'); ylabel('g(x)');
  title('Đồ thị hàm số ở ý c');
  legend('g(x)','Trục hoành','Nghiệm tại gốc tọa độ','Location','northeast');
  print(gcf,'lab3_bai2c.png','-dpng','-r180');
  ```
]

#explanation((
  (13, "Kết thúc vòng lặp qua hai khoảng."),
  (14, "Tạo lưới x để vẽ hàm trong khoảng lớn."),
  (15, "Chuyển biểu thức symbolic thành hàm dùng để vẽ."),
  (16, "Mở hình, vẽ hàm, bật lưới và giữ hệ trục."),
  (17, "Vẽ trục hoành và đánh dấu nghiệm đúng tại 0."),
  (18, "Ghi tên hai trục."),
  (19, "Đặt tiêu đề đồ thị cho ý c."),
  (20, "Ghi chú giải hàm, trục hoành và điểm nghiệm đúng."),
  (21, "Xuất hình minh họa với độ phân giải 180 dpi."),
))

== Hình kết quả minh họa

#picture(
  "lab3_bai2c.png",
  [Hàm số ý c trên khoảng [-0,5; 0,5]; nghiệm đúng tại gốc tọa độ, xuất từ MATLAB],
)

#pagebreak()
= Tổ chức mã và kiểm tra kết quả

== Các tệp của Bài 3

Bốn tệp `chiadoi.m`, `lap.m`, `tieptuyen.m` và `daycung.m` có đúng giao diện vào/ra theo đề. `bai1_symbol.m` thực hiện Bài tập 1; `bai2a.m`, `bai2b.m` và `bai2c.m` áp dụng các hàm cho đủ các ý của Bài tập 2. Đặt các tệp trong cùng thư mục làm việc MATLAB rồi chạy script cần xem, hoặc dùng `run_all_lab3.m` để chạy lần lượt toàn bài.

`syms`, `matlabFunction` và `diff` cần Symbolic Math Toolbox. Các hàm tính số sau khi chuyển biểu thức dùng radian. Hai hình được lưu khi chạy ý a và ý c; chạy ý b không cần tạo thêm hình vì cùng phương trình với ý a.

== Code chạy toàn bài – giải thích từng dòng

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  Tệp `run_all_lab3.m`, dòng 1–4.
  #codly-offset(offset: 0)
  ```matlab
  bai1_symbol;
  bai2a;
  bai2b;
  bai2c;
  ```
]

#explanation((
  (1, "Chạy bài chuyển biểu thức symbolic thành hàm."),
  (2, "Chạy ý a với khoảng [-1, 2]."),
  (3, "Chạy ý b với khoảng [1, 2]."),
  (4, "Chạy ý c cho cả hai khoảng của đề."),
))

== Kiểm tra và phạm vi hoàn thành

Các script và hàm đã được chạy trực tiếp trên MATLAB R2025b Update 7. Đã kiểm tra giá trị symbolic tại 2, toàn bộ số lần lặp trong các bảng, giá trị hàm tại mỗi xấp xỉ, điều kiện dừng và sai số đối chiếu. Chia đôi, dây cung và tiếp tuyến nhận biết nghiệm đúng tại đầu khoảng; cả bốn hàm báo lỗi khi hai đầu cùng dấu. Newton kiểm tra mẫu số trước khi chia.

Bài 3 đã hoàn thành Bài tập 1 và Bài tập 2 với đủ bốn hàm, các ý a, b và hai khoảng của ý c. Báo cáo trình bày công thức theo phần lý thuyết ở trang 22–24 và dữ kiện ở trang 24–25 của giáo trình. Tệp ZIP chỉ chứa 9 tệp MATLAB của Bài 3; báo cáo PDF nộp riêng.

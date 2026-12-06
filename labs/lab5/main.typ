#import "../style_lab5_8.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(5, "ĐA THỨC NỘI SUY")


= Bài tập 1. Nội suy Lagrange

== Trả lời câu hỏi và lời giải ý a–d

Bài thực hành sử dụng dữ liệu trong _Giáo trình thực hành Phương pháp tính 2026_, phần “Đa thức nội suy”. Bốn nút xác định một đa thức bậc tối đa ba. Khi lập đa thức, giữ nguyên các tung độ đã làm tròn trong đề. Giá trị hàm sin dùng để đối chiếu được tính theo rađian. Các bảng số và đoạn mã thống nhất dùng dấu chấm thập phân.

#bang(
  ([Chỉ số $i$], [$x_i$], [$y_i$]),
  (
    ([0], [0.1], [0.09983]),
    ([1], [0.2], [0.19867]),
    ([2], [0.3], [0.29552]),
    ([3], [0.4], [0.38942]),
  ),
)

=== Ý a. Công thức và cách xây dựng hàm

Với bốn nút phân biệt, bài giảng xây dựng đa thức từ các cơ sở Lagrange.

$
  L_i (x)=product_(0 <= j <= 3, j != i) (x-x_j)/(x_i-x_j), quad
  p_L (x)=sum_(i=0)^3 y_i L_i (x).
$

Trước hết, tính tích các hiệu hoành độ $d_i$ ở mẫu số.

$ d_0=(-0.1)(-0.2)(-0.3)=-0.006, quad d_1=(0.1)(-0.1)(-0.2)=0.002, $
$ d_2=(0.2)(0.1)(-0.1)=-0.002, quad d_3=(0.3)(0.2)(0.1)=0.006. $

Tiếp theo, thay các nút và $d_i$ vào từng cơ sở.

$ L_0(x)=((x-0.2)(x-0.3)(x-0.4))/(-0.006), $
$ L_1(x)=((x-0.1)(x-0.3)(x-0.4))/(0.002), $
$ L_2(x)=((x-0.1)(x-0.2)(x-0.4))/(-0.002), $
$ L_3(x)=((x-0.1)(x-0.2)(x-0.3))/(0.006). $

Cuối cùng, nhân từng cơ sở với tung độ tương ứng rồi cộng.

$ p_L (x)=0.09983 L_0(x)+0.19867 L_1(x)+0.29552 L_2(x)+0.38942 L_3(x). $

Vòng lặp ngoài chọn chỉ số $i$ và vòng lặp trong nhân lần lượt các thừa số có $j != i$. Biến `product` chứa $y_i L_i (x)$, còn `result` chứa tổng đã tích lũy. Khi đầu vào `x` là một vectơ, phép nhân `.*` thực hiện độc lập tại từng điểm.

=== Ý b. Thay hai điểm cần tính

Thay $x=0.14$ vào cơ sở thứ nhất cho

$ L_0(0.14)=((-0.06)(-0.16)(-0.26))/(-0.006)=0.416. $

Nhân giá trị này với $y_0$ được $0.04152928$. Làm tương tự cho ba cơ sở còn lại.

#bang(
  ([$i$], [$L_i (0.14)$], [$y_i L_i (0.14)$]),
  (
    ([0], [0.416], [0.04152928]),
    ([1], [0.832], [0.16529344]),
    ([2], [-0.312], [-0.09220224]),
    ([3], [0.064], [0.02492288]),
  ),
)

$
  p_L (0.14) & =0.04152928+0.16529344-0.09220224+0.02492288 \
             & =0.13954336.
$

Tính theo cùng cách tại $x=0.46$.

#bang(
  ([$i$], [$L_i (0.46)$], [$y_i L_i (0.46)$]),
  (
    ([0], [-0.416], [-0.04152928]),
    ([1], [1.728], [0.34330176]),
    ([2], [-2.808], [-0.82982016]),
    ([3], [2.496], [0.97199232]),
  ),
)

$
  p_L (0.46) & = -0.04152928+0.34330176-0.82982016+0.97199232 \
             & =0.44394464.
$

Điểm $0.14$ thuộc khoảng $[0.1,0.4]$ nên giá trị thứ nhất là kết quả nội suy. Điểm $0.46$ nằm ngoài khoảng đó nên giá trị thứ hai là kết quả ngoại suy bằng chính đa thức đã lập.

=== Ý c. So sánh với hàm sin

Đặt sai số có dấu $e(x)=p_L (x)-sin(x)$. Từ đó tính sai số tuyệt đối và sai số tương đối phần trăm.

$
  E_a (x)=abs(e(x)), quad E_r (x)=abs(e(x)/sin(x)) times 100%, quad sin(x) != 0.
$

#bang(
  ([$x$], [$p_L (x)$], [$sin(x)$]),
  (
    ([0.14], [0.139543360000], [0.139543114644]),
    ([0.46], [0.443944640000], [0.443948106966]),
  ),
)
#bang(
  ([$x$], [$e(x)$], [$E_a (x)$], [$E_r (x)$]),
  (
    (
      [0.14],
      [$2.453557635 times 10^(-7)$],
      [$2.453557635 times 10^(-7)$],
      [0.000175828%],
    ),
    (
      [0.46],
      [$-3.466965520 times 10^(-6)$],
      [$3.466965520 times 10^(-6)$],
      [0.000780939%],
    ),
  ),
  columns: (1.25cm, 1fr, 1fr, 1fr),
)

Đa thức cho giá trị lớn hơn hàm sin tại $0.14$ và nhỏ hơn hàm sin tại $0.46$. Trong hai điểm khảo sát, sai số tuyệt đối ở điểm ngoại suy lớn hơn. Kết quả so sánh phản ánh đồng thời sai số xấp xỉ của đa thức và ảnh hưởng của việc làm tròn tung độ tại các nút.

=== Ý d. Biểu thức Lagrange với dữ liệu ký hiệu

Trong MATLAB, khai báo `syms t` rồi dùng `sym(xa,'r')` và `sym(ya,'r')` để chuyển các số thập phân của đề thành số hữu tỉ. Gọi $N_i (x)$ là tích ba nhân tử ở tử số của $L_i (x)$. Khai triển bốn tích cho các đa thức sau.

$
  N_0(x) & = x^3-0.9x^2+0.26x-0.024, \
  N_1(x) & = x^3-0.8x^2+0.19x-0.012, \
  N_2(x) & = x^3-0.7x^2+0.14x-0.008, \
  N_3(x) & = x^3-0.6x^2+0.11x-0.006.
$

Các hệ số nhân $y_i/d_i$ lần lượt là $-9983/600$, $19867/200$, $-3694/25$ và $19471/300$. Quy đồng mẫu số rồi gom theo lũy thừa của $x$.

$
  600p_L (x) & = -9983N_0(x)+59601N_1(x)-88656N_2(x)+38942N_3(x) \
             & = -96x^3-2.1x^2+600.39x-0.024.
$

Chia hai vế cho $600$ cho biểu thức mà lệnh `expand` trả về.

$ p_L (x)=-4/25 x^3-7/2000 x^2+20013/20000 x-1/25000. $

Thay từng nút vào biểu thức đã rút gọn cho đúng bốn tung độ của đề.

$ p_L (0.1)=0.09983, quad p_L (0.2)=0.19867, $
$ p_L (0.3)=0.29552, quad p_L (0.4)=0.38942. $

=== Mã MATLAB: `Lagrange.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function result = Lagrange(xa,ya,x)
  n = numel(xa);
  assert(n > 0 && numel(ya) == n,'Dữ liệu không hợp lệ.');
  assert(numel(unique(xa)) == n,'Các nút phải phân biệt.');
  result = zeros(size(x));
  for i = 1:n
      product = ya(i)*ones(size(x));
      for j = 1:n
          if i ~= j
              product = product.*(x-xa(j))/(xa(i)-xa(j));
          end
      end
  ```
]

#giaithich((
  (
    [1],
    [Khai báo hàm nội suy Lagrange với các nút xa, tung độ ya và điểm cần tính x.],
  ),
  ([2], [Lấy số nút nội suy.]),
  ([3], [Kiểm tra dữ liệu không rỗng và hai mảng có cùng số phần tử.]),
  ([4], [Loại trường hợp trùng nút vì mẫu số của cơ sở sẽ bằng không.]),
  ([5], [Khởi tạo kết quả cùng kích thước với điểm hoặc mảng điểm cần tính.]),
  ([6], [Duyệt từng số hạng trong tổng Lagrange.]),
  ([7], [Bắt đầu số hạng thứ i bằng tung độ tương ứng.]),
  ([8], [Duyệt các nút tham gia tích cơ sở.]),
  ([9], [Bỏ qua chính nút đang xét.]),
  ([10], [Nhân thêm một thừa số của cơ sở tại từng điểm trong mảng.]),
  ([11], [Kết thúc điều kiện khác nút.]),
  ([12], [Hoàn thành tích của số hạng thứ i.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 15.
  #codly-offset(offset: 12)
  ```matlab
      result = result+product;
  end
  end
  ```
]

#giaithich((
  ([13], [Cộng số hạng vào đa thức nội suy.]),
  ([14], [Kết thúc tổng theo các nút.]),
  ([15], [Trả kết quả và kết thúc hàm.]),
))

=== Mã MATLAB: `DaThucLagrange.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function p = DaThucLagrange(xa,ya)
  syms t;
  xs = sym(xa,'r'); ys = sym(ya,'r');
  p = sym(0);
  for i = 1:numel(xs)
      q = ys(i);
      for j = 1:numel(xs)
          if i ~= j
              q = q*(t-xs(j))/(xs(i)-xs(j));
          end
      end
      p = p+q;
  ```
]

#giaithich((
  ([1], [Khai báo hàm trả về đa thức Lagrange ở dạng ký hiệu.]),
  ([2], [Tạo biến ký hiệu t bằng công cụ Symbolic Math Toolbox.]),
  ([3], [Đổi dữ liệu thập phân đã cho thành các số hữu tỉ tương ứng.]),
  ([4], [Khởi tạo tổng ký hiệu bằng không.]),
  ([5], [Duyệt từng nút của bảng dữ liệu.]),
  ([6], [Bắt đầu số hạng bằng tung độ tại nút.]),
  ([7], [Duyệt các thừa số của cơ sở Lagrange.]),
  ([8], [Không đưa nút i vào tích.]),
  ([9], [Nhân thêm một thừa số dưới dạng ký hiệu chính xác.]),
  ([10], [Kết thúc điều kiện chọn nút.]),
  ([11], [Hoàn tất cơ sở Lagrange hiện tại.]),
  ([12], [Cộng số hạng vào đa thức.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 15.
  #codly-offset(offset: 12)
  ```matlab
  end
  p = expand(p);
  end
  ```
]

#giaithich((
  ([13], [Hoàn tất tổng Lagrange.]),
  ([14], [Khai triển và gom các lũy thừa của biến t.]),
  ([15], [Trả đa thức ký hiệu.]),
))

= Bài tập 2. Nội suy Newton

== Trả lời câu hỏi và lời giải ý a–e

=== Ý a. Lập các tỉ hiệu

Với cùng bốn nút, tỉ hiệu cấp một bằng hiệu tung độ chia cho hiệu hoành độ. Xét lần lượt từng cặp nút liền kề theo thứ tự tăng.

$ y[x_i,x_(i+1)]=(y_(i+1)-y_i)/(x_(i+1)-x_i). $
$ y[x_0,x_1]=(0.19867-0.09983)/0.1=0.9884, $
$ y[x_1,x_2]=(0.29552-0.19867)/0.1=0.9685, $
$ y[x_2,x_3]=(0.38942-0.29552)/0.1=0.9390. $

Tỉ hiệu cấp hai lấy hiệu hai tỉ hiệu cấp một kế tiếp rồi chia cho khoảng cách giữa hai nút ngoài cùng.

$ y[x_0,x_1,x_2]=(0.9685-0.9884)/(0.3-0.1)=-0.0995, $
$ y[x_1,x_2,x_3]=(0.9390-0.9685)/(0.4-0.2)=-0.1475. $

Áp dụng quy tắc đó một lần nữa cho tỉ hiệu cấp ba.

$ y[x_0,x_1,x_2,x_3]=(-0.1475-(-0.0995))/(0.4-0.1)=-0.16. $

#bang(
  ([Nút], [$y$], [Cấp 1], [Cấp 2], [Cấp 3]),
  (
    ([$x_0=0.1$], [0.09983], [0.9884], [-0.0995], [-0.16]),
    ([$x_1=0.2$], [0.19867], [0.9685], [-0.1475], []),
    ([$x_2=0.3$], [0.29552], [0.939], [], []),
    ([$x_3=0.4$], [0.38942], [], [], []),
  ),
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
)

Hàm `DividedDifference` trả hàng đầu của bảng tam giác, tức các hệ số $d=(0.09983,0.9884,-0.0995,-0.16)$. Khi xử lý nút $x_2$, thuật toán trong giáo trình cập nhật cùng một phần tử qua hai lượt. Lượt đầu tính $(0.09983-0.29552)/(0.1-0.3)=0.97845$. Lượt tiếp theo lấy $(0.9884-0.97845)/(0.2-0.3)=-0.0995$ để thu hệ số cấp hai.

=== Ý b và ý c. Tính biểu thức Newton và ghép hai hàm

Dùng hàng đầu của bảng tỉ hiệu để lập đa thức Newton tiến xuất phát từ $x_0$.

$
  p_N (x) & = 0.09983+0.9884(x-0.1)-0.0995(x-0.1)(x-0.2) \
          & -0.16(x-0.1)(x-0.2)(x-0.3).
$

Nhóm các thừa số chung để đánh giá đa thức ở dạng lồng.

$
  p_N (x) & = 0.09983 \
          & quad +(x-0.1)(0.9884+(x-0.2)(-0.0995-0.16(x-0.3))).
$

Hàm `NewtonForm` bắt đầu từ hệ số cấp ba, sau đó lần lượt nhân với nhân tử của nút đang xét và cộng hệ số kế tiếp. Cú pháp `n-1:-1:1` duyệt ngược các hệ số với bước âm một. Hàm `NewtonInterpolation` lập hệ số tỉ hiệu rồi gọi `NewtonForm` để tính giá trị tại điểm yêu cầu.

=== Ý d. Thay số và đối chiếu với Lagrange

Tại $x=0.14$, các tích lần lượt là $0.04$, $-0.0024$ và $0.000384$.

$
  p_N (0.14) & = 0.09983+0.9884(0.04)-0.0995(-0.0024)-0.16(0.000384) \
             & = 0.09983+0.039536+0.0002388-0.00006144 \
             & = 0.13954336.
$

Tại $x=0.46$, các tích lần lượt là $0.36$, $0.0936$ và $0.014976$.

$
  p_N (0.46) & = 0.09983+0.9884(0.36)-0.0995(0.0936)-0.16(0.014976) \
             & = 0.09983+0.355824-0.0093132-0.00239616 \
             & = 0.44394464.
$

#block(breakable: false)[
  #bang(
    ([$x$], [Lagrange], [Newton]),
    (
      ([0.14], [0.13954336000], [0.13954336000]),
      ([0.46], [0.44394464000], [0.44394464000]),
    ),
  )
]

Hai phương pháp biểu diễn cùng một đa thức qua bốn nút. Tại $0.46$, MATLAB cho độ chênh khoảng $3.3 times 10^(-16)$ do thứ tự thực hiện các phép tính số thực.

=== Ý e. Biểu thức Newton với dữ liệu ký hiệu

Tính tỉ hiệu bằng số hữu tỉ và lắp các tầng theo dạng Newton. Khi khai triển, tích hai nhân tử đầu bằng $x^2-0.3x+0.02$. Nhân tiếp với $(x-0.3)$ cho $x^3-0.6x^2+0.11x-0.006$. Thay hai tích vào dạng Newton và gom hệ số.

$
  p_N (x) & = 0.09983+0.9884(x-0.1)-0.0995(x^2-0.3x+0.02) \
          & quad -0.16(x^3-0.6x^2+0.11x-0.006) \
          & = -0.16x^3-0.0035x^2+1.00065x-0.00004.
$

Biểu thức có các hệ số bằng đúng các hệ số Lagrange ở Bài tập 1. Phép kiểm tra `isAlways(pL == pN)` xác nhận sự đồng nhất bằng tính toán ký hiệu.

=== Mã MATLAB: `DividedDifference.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 11.
  #codly-offset(offset: 0)
  ```matlab
  function d = DividedDifference(xa,ya)
  n = numel(xa);
  assert(n > 0 && numel(ya) == n,'Dữ liệu không hợp lệ.');
  assert(numel(unique(xa)) == n,'Các nút phải phân biệt.');
  d = ya;
  for i = 1:n
      for j = 1:i-1
          d(i) = (d(j)-d(i))/(xa(j)-xa(i));
      end
  end
  end
  ```
]

#giaithich((
  ([1], [Khai báo hàm tính các hệ số tỉ hiệu theo thứ tự của giáo trình.]),
  ([2], [Xác định số nút.]),
  ([3], [Kiểm tra số phần tử của dữ liệu đầu vào.]),
  ([4], [Bảo đảm tất cả các hiệu hoành độ ở mẫu đều khác không.]),
  ([5], [Sao chép tung độ làm giá trị khởi đầu của mảng tỉ hiệu.]),
  ([6], [Xây dựng lần lượt hệ số Newton thứ i.]),
  ([7], [Tăng dần cấp tỉ hiệu bằng các hệ số đã tính trước đó.]),
  ([8], [Cập nhật đúng công thức truy hồi trong giáo trình.]),
  ([9], [Hoàn tất các cập nhật cho hệ số thứ i.]),
  ([10], [Kết thúc quá trình lập mảng hệ số.]),
  ([11], [Trả mảng hệ số Newton.]),
))

=== Mã MATLAB: `NewtonForm.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 8.
  #codly-offset(offset: 0)
  ```matlab
  function result = NewtonForm(xa,da,x)
  n = numel(da);
  assert(n > 0 && numel(xa) == n,'Dữ liệu không hợp lệ.');
  result = da(n)*ones(size(x));
  for i = n-1:-1:1
      result = result.*(x-xa(i))+da(i);
  end
  end
  ```
]

#giaithich((
  ([1], [Khai báo hàm tính giá trị của đa thức Newton từ các hệ số tỉ hiệu.]),
  ([2], [Lấy số hệ số Newton.]),
  ([3], [Kiểm tra số hệ số khớp với số nút.]),
  ([4], [Khởi đầu biểu thức lồng bằng hệ số cuối cùng.]),
  ([5], [Đi từ hệ số kế cuối về hệ số đầu với bước lặp âm một.]),
  ([6], [Nhân phần đã tính với nhân tử Newton rồi cộng hệ số hiện tại.]),
  ([7], [Kết thúc việc tính biểu thức lồng.]),
  ([8], [Trả giá trị nội suy.]),
))

=== Mã MATLAB: `NewtonInterpolation.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 4.
  #codly-offset(offset: 0)
  ```matlab
  function result = NewtonInterpolation(xa,ya,x)
  d = DividedDifference(xa,ya);
  result = NewtonForm(xa,d,x);
  end
  ```
]

#giaithich((
  ([1], [Khai báo hàm kết hợp hai bước nội suy Newton.]),
  ([2], [Tính các hệ số tỉ hiệu từ dữ liệu ban đầu.]),
  ([3], [Thay hệ số và điểm cần tính vào biểu thức Newton.]),
  ([4], [Kết thúc hàm kết hợp.]),
))

=== Mã MATLAB: `DaThucNewton.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 10.
  #codly-offset(offset: 0)
  ```matlab
  function p = DaThucNewton(xa,ya)
  syms t;
  xs = sym(xa,'r'); ys = sym(ya,'r');
  d = DividedDifference(xs,ys);
  p = d(end);
  for i = numel(d)-1:-1:1
      p = p*(t-xs(i))+d(i);
  end
  p = expand(p);
  end
  ```
]

#giaithich((
  ([1], [Khai báo hàm xây dựng đa thức Newton ký hiệu.]),
  ([2], [Khai báo biến độc lập t.]),
  ([3], [Biểu diễn chính xác các số thập phân đầu vào dưới dạng hữu tỉ.]),
  ([4], [Tính tỉ hiệu bằng cùng thuật toán, trên dữ liệu ký hiệu.]),
  ([5], [Khởi đầu biểu thức lồng bằng hệ số cuối.]),
  ([6], [Duyệt lùi các hệ số còn lại.]),
  ([7], [Ghép thêm một tầng của đa thức Newton.]),
  ([8], [Hoàn tất biểu thức lồng.]),
  ([9], [Khai triển để so sánh trực tiếp với đa thức Lagrange.]),
  ([10], [Trả đa thức ký hiệu đã thu gọn.]),
))

= Chương trình chạy và kết quả minh họa

Chạy `run_all_lab5` trong MATLAB để giải cả hai bài tập và tạo hình. Các hàm dùng `syms` cần Symbolic Math Toolbox.

=== Mã MATLAB: `run_all_lab5.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function S = run_all_lab5()
  xa = [0.1 0.2 0.3 0.4];
  ya = [0.09983 0.19867 0.29552 0.38942];
  x = [0.14 0.46];
  S.lagrange = Lagrange(xa,ya,x);
  S.d = DividedDifference(xa,ya);
  S.newton = NewtonInterpolation(xa,ya,x);
  S.exact = sin(x);
  S.error = S.lagrange-S.exact;
  S.relative = abs(S.error./S.exact)*100;
  pL = DaThucLagrange(xa,ya);
  pN = DaThucNewton(xa,ya);
  ```
]

#giaithich((
  ([1], [Khai báo chương trình chạy toàn bộ Bài 5 và trả cấu trúc kết quả S.]),
  ([2], [Nhập đúng bốn hoành độ của đề.]),
  (
    [3],
    [Nhập đúng các tung độ đã làm tròn trong bảng của đề.],
  ),
  (
    [4],
    [Chọn hai điểm cần tính, trong đó điểm thứ hai nằm ngoài miền các nút.],
  ),
  ([5], [Tính giá trị theo Lagrange.]),
  ([6], [Lưu các hệ số tỉ hiệu để kiểm tra.]),
  ([7], [Tính giá trị theo Newton với cùng bảng dữ liệu.]),
  ([8], [Tính giá trị sin đối chiếu với góc ở đơn vị rađian.]),
  ([9], [Tính sai số có dấu của đa thức so với hàm sin.]),
  ([10], [Đổi sai số tương đối tuyệt đối sang phần trăm.]),
  ([11], [Tạo đa thức Lagrange ký hiệu.]),
  ([12], [Tạo đa thức Newton ký hiệu.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 21.
  #codly-offset(offset: 12)
  ```matlab
  assert(isAlways(pL == pN),'Hai đa thức không trùng nhau.');
  assert(max(abs(Lagrange(xa,ya,xa)-ya)) < 1e-12);
  S.polynomial = char(pL);
  disp(table(x',S.lagrange',S.newton',S.exact',S.error'));
  disp(pL);
  xx = linspace(0.1,0.46,400);
  VeDoThi({xa,xx,xx},{ya,Lagrange(xa,ya,xx),sin(xx)},...
      {'ko','b-','r--'},{'Dữ liệu','Lagrange và Newton','Hàm sin'},'lab5_noisuy.png');
  end
  ```
]

#giaithich((
  ([13], [Kiểm tra hai biểu thức trùng nhau về đại số.]),
  ([14], [Kiểm tra đa thức đi qua đủ bốn nút đã cho.]),
  ([15], [Chuyển biểu thức ký hiệu sang chuỗi để lưu kết quả.]),
  (
    [16],
    [In bảng gồm điểm tính, hai kết quả nội suy, giá trị đối chiếu và sai số.],
  ),
  ([17], [In đa thức đã khai triển.]),
  ([18], [Tạo lưới dày để vẽ đa thức và hàm đối chiếu.]),
  ([19], [Truyền bảng nút, đa thức và hàm sin vào hàm vẽ.]),
  ([20], [Gán kiểu nét, chú giải và tên hình kết quả.]),
  ([21], [Kết thúc chương trình Bài 5.]),
))

=== Mã MATLAB: `VeDoThi.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function VeDoThi(X,Y,kieu,nhan,ten,tenX,tenY)
  if nargin < 6, tenX = 'x'; end
  if nargin < 7, tenY = 'y'; end
  fig = figure('Visible','off','Color','w');
  hold on;
  for k = 1:numel(X)
      plot(X{k},Y{k},kieu{k},'LineWidth',1.5);
  end
  grid on; box on;
  xlabel(tenX,'Color','k'); ylabel(tenY,'Color','k');
  legend(nhan,'Location','best','Color','w','TextColor','k',...
      'FontName','Times New Roman','FontSize',13);
  ```
]

#giaithich((
  (
    [1],
    [Khai báo hàm vẽ nhiều bộ dữ liệu và nhận nhãn trục tùy theo biến đang xét.],
  ),
  ([2], [Dùng nhãn x nếu lời gọi không chỉ định tên trục hoành.]),
  ([3], [Dùng nhãn y nếu lời gọi không chỉ định tên trục tung.]),
  ([4], [Tạo hình nền trắng để xuất kết quả mà không mở cửa sổ.]),
  ([5], [Giữ các đường trên cùng một hệ trục.]),
  ([6], [Duyệt lần lượt các bộ dữ liệu cần biểu diễn.]),
  ([7], [Vẽ bộ dữ liệu thứ k theo kiểu nét và dấu đã chọn.]),
  ([8], [Kết thúc vòng lặp vẽ dữ liệu.]),
  ([9], [Hiển thị lưới và khung để đọc tọa độ.]),
  ([10], [Ghi nhãn trục màu đen, đúng với biến gốc hoặc biến logarit.]),
  ([11], [Đặt chú giải nền trắng và chữ đen để đọc rõ khi in.]),
  ([12], [Đặt phông và cỡ chữ của chú giải giống phần báo cáo.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 18.
  #codly-offset(offset: 12)
  ```matlab
  set(gca,'Color','w','XColor','k','YColor','k');
  set(gca,'FontName','Times New Roman','FontSize',13);
  set(fig,'Position',[100 100 1100 560]);
  exportgraphics(fig,ten,'Resolution',200);
  close(fig);
  end
  ```
]

#giaithich((
  ([13], [Cố định nền trục trắng và vạch chia đen, độc lập giao diện MATLAB.]),
  ([14], [Đặt phông và cỡ chữ thống nhất cho hệ trục.]),
  ([15], [Tạo khung hình ngang đủ rộng để quan sát các đường.]),
  (
    [16],
    [Lưu hình theo tên được truyền vào với độ phân giải 200 điểm trên inch.],
  ),
  ([17], [Đóng đúng hình vừa tạo sau khi xuất.]),
  ([18], [Kết thúc hàm vẽ đồ thị.]),
))

#hinh(
  image("assets/lab5_noisuy.png", width: 100%),
  [Đa thức nội suy qua bốn nút và hàm sin trên khoảng khảo sát. Hai biểu diễn Lagrange và Newton trùng nhau; phần từ 0.4 đến 0.46 là miền ngoại suy.],
)

Ở tỉ lệ của hình, đường đa thức gần trùng với đường sin. Bảng sai số ở Bài tập 1 lượng hóa độ chênh tại hai điểm cần tính. Bốn dấu tròn trên đồ thị đánh dấu các nút đã dùng để lập đa thức.

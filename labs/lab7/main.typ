#import "../style_lab5_8.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(7, "TÍNH GẦN ĐÚNG ĐẠO HÀM VÀ TÍCH PHÂN")


= Bài tập 1. Tính gần đúng đạo hàm của arcsin

== Trả lời câu hỏi và lời giải ý a–b

Bài giải sử dụng phần “Tính gần đúng đạo hàm và tích phân” của _Giáo trình thực hành Phương pháp tính 2026_ (tr. 42–46). Các tung độ được lấy theo đề và biểu diễn bằng rađian. Dấu chấm là dấu thập phân trong bảng số và trong MATLAB.

#bang(
  ([$i$], [$x_i$], [$y_i$]),
  (
    ([0], [0.1], [0.1002]),
    ([1], [0.3], [0.3047]),
    ([2], [0.5], [0.5236]),
    ([3], [0.7], [0.7754]),
    ([4], [0.9], [1.1198]),
  ),
)

Điểm cần tính là nút $x_2=0.5$. Hai nút kề $x_1=0.3$ và $x_3=0.7$ nằm cách điểm này cùng một bước $h=0.2$. Đạo hàm chính xác dùng để đối chiếu là

$ h=0.2, quad f(x)=arcsin x, quad f'(x)=1/sqrt(1-x^2), quad abs(x)<1, $
$ f'(0.5)=1/sqrt(1-0.5^2)=2/sqrt(3) approx 1.154700538379. $

=== Ý a. Sai phân trung tâm từ khai triển Taylor

Viết khai triển Taylor ở hai phía của điểm $x$.

$ f(x+h)=f(x)+h f'(x)+h^2/2 f''(x)+h^3/6 f'''(x)+dots, $
$ f(x-h)=f(x)-h f'(x)+h^2/2 f''(x)-h^3/6 f'''(x)+dots. $

Lấy dòng thứ nhất trừ dòng thứ hai để triệt tiêu các số hạng bậc chẵn. Chia cho $2h$, ta được $f'(x)$ cộng với số hạng sai số đầu tiên $h^2 f'''(x)/6$ và các số hạng bậc cao hơn. Do đó thương sai phân trung tâm xấp xỉ đạo hàm với sai số cắt cụt bậc hai.

$ D_c f(x)=(f(x+h)-f(x-h))/(2h), quad D_c f(x)-f'(x)=O(h^2). $

Thay hai tung độ tại $0.7$ và $0.3$ từ bảng.

$ D_c f(0.5)=(0.7754-0.3047)/(2(0.2))=0.4707/0.4=1.17675. $

Sai số có dấu là hiệu giữa giá trị xấp xỉ và giá trị chính xác. Sai số tuyệt đối và sai số tương đối phần trăm được tính từ hiệu này.

$ e_c=1.17675-1.154700538379 approx 0.022049461621, $
$ E_(a,c)=abs(e_c), quad E_(r,c)=abs(e_c)/1.154700538379 times 100%. $

Ký hiệu $O(h^2)$ mô tả sai số cắt cụt khi dùng giá trị hàm chính xác và giảm bước trong miền trơn. Với bảng đã cho, độ làm tròn của các tung độ cũng ảnh hưởng đến sai số quan sát được.

=== Ý b. Đạo hàm đa thức nội suy Lagrange

Đa thức nội suy qua năm cặp dữ liệu có bậc không vượt quá bốn và được viết dưới dạng Lagrange.

$
  p_4(x)=sum_(i=0)^4 y_i L_i (x), quad L_i (x)=product_(j=0,j != i)^4 (x-x_j)/(x_i-x_j).
$

Các tích ở mẫu số của năm cơ sở có giá trị

$ d_0=0.0384, quad d_1=-0.0096, quad d_2=0.0064, $
$ d_3=-0.0096, quad d_4=0.0384. $

Chẳng hạn $d_0=(-0.2)(-0.4)(-0.6)(-0.8)=0.0384$. Thay năm tung độ và các mẫu số vào tổng Lagrange được

$
  p_4(x) & =0.1002 ((x-0.3)(x-0.5)(x-0.7)(x-0.9))/0.0384 \
         & +0.3047 ((x-0.1)(x-0.5)(x-0.7)(x-0.9))/(-0.0096) \
         & +0.5236 ((x-0.1)(x-0.3)(x-0.7)(x-0.9))/0.0064 \
         & +0.7754 ((x-0.1)(x-0.3)(x-0.5)(x-0.9))/(-0.0096) \
         & +1.1198 ((x-0.1)(x-0.3)(x-0.5)(x-0.7))/0.0384.
$

Khai triển và thu gọn các số hạng đồng bậc bằng phép toán ký hiệu được

$ p_4(x)=103/96 x^4-213/160 x^3+907/1200 x^2+2721/3200 x+2827/320000. $

Lấy đạo hàm từng hạng theo phương pháp của bài giảng được

$ p'_4(x)=103/24 x^3-639/160 x^2+907/600 x+2721/3200. $

Giá trị đạo hàm tại $x=0.5$ được tính bằng phép thế trực tiếp.

$ p'_4(0.5)=103/192-639/640+907/1200+2721/3200 $
$ p'_4(0.5)=1373/1200 approx 1.144166666667. $

Tại $x=0.5$, đạo hàm của các cơ sở lần lượt bằng $L'_0=5/12$, $L'_1=-10/3$, $L'_2=0$, $L'_3=10/3$ và $L'_4=-5/12$. Nhân từng đạo hàm với tung độ tương ứng rồi cộng để kiểm tra trực tiếp.

$ p'_4(0.5)=(5/12)(0.1002)-(10/3)(0.3047)+(10/3)(0.7754)-(5/12)(1.1198). $

Kết quả $1373/1200$ trùng với giá trị thu được khi đạo hàm đa thức đã khai triển.

#bang(
  ([Cách tính], [Đạo hàm gần đúng], [Sai số có dấu]),
  (
    ([Trung tâm], [1.176750000000], [0.022049461621]),
    ([Lagrange], [1.144166666667], [-0.010533871713]),
  ),
)
#bang(
  ([Cách tính], [Sai số tuyệt đối], [Sai số tương đối]),
  (
    ([Trung tâm], [0.022049461621], [1.90953939%]),
    ([Lagrange], [0.010533871713], [0.91226005%]),
  ),
)

Tại $x=0.5$, sai số tuyệt đối của sai phân trung tâm qua hai nút kề lớn gấp khoảng $2.09$ lần sai số của đạo hàm đa thức Lagrange qua năm nút.

=== Mã MATLAB: `DaoHamLagrange.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function [p,dp,value] = DaoHamLagrange(xa,ya,x0)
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
  (
    [1],
    [Khai báo hàm trả đa thức, đạo hàm và giá trị đạo hàm tại điểm cần tính.],
  ),
  ([2], [Tạo biến ký hiệu để đạo hàm bằng MATLAB.]),
  ([3], [Đổi đúng dữ liệu thập phân của đề thành số hữu tỉ.]),
  ([4], [Khởi tạo đa thức nội suy.]),
  ([5], [Duyệt từng số hạng Lagrange.]),
  ([6], [Khởi đầu số hạng từ tung độ của nút.]),
  ([7], [Duyệt các thừa số của cơ sở.]),
  ([8], [Bỏ qua chính nút i.]),
  ([9], [Tạo thừa số cơ sở Lagrange.]),
  ([10], [Kết thúc điều kiện khác nút.]),
  ([11], [Hoàn thành số hạng hiện tại.]),
  ([12], [Cộng số hạng vào đa thức.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 17.
  #codly-offset(offset: 12)
  ```matlab
  end
  p = expand(p);
  dp = diff(p,t);
  value = double(subs(dp,t,sym(x0,'r')));
  end
  ```
]

#giaithich((
  ([13], [Hoàn tất nội suy năm nút.]),
  ([14], [Khai triển đa thức để trình bày và kiểm tra.]),
  ([15], [Đạo hàm đa thức nội suy theo biến t.]),
  ([16], [Thay điểm cần tính vào đạo hàm và đổi kết quả sang số thực.]),
  ([17], [Trả ba kết quả của phương pháp nội suy.]),
))

#hinh(
  image("assets/lab7_dathuc.png", width: 100%),
  [Năm nút arcsin, đa thức Lagrange bậc bốn và hàm arcsin trên đoạn từ 0.1 đến 0.9.],
)

= Bài tập 2. Tích phân bằng công thức hình thang

== Trả lời câu hỏi và lời giải ý a–b

=== Ý a. Công thức ghép và thuật toán

Chia đoạn $[a,b]$ thành $N$ đoạn bằng nhau, đặt $h=(b-a)/N$ và $x_i=a+i h$. Trên mỗi đoạn, thay đồ thị hàm bởi đoạn thẳng nối hai giá trị đầu mút. Diện tích hình thang thứ $i$ được tính theo

$ T_i=h/2 (f(x_i)+f(x_(i+1))). $

Cộng từ $i=0$ đến $N-1$. Các nút nội bộ xuất hiện hai lần và mỗi đầu mút xuất hiện một lần, tạo thành tổng có trọng số

$ T_N=h/2 (f(a)+2 sum_(i=1)^(N-1) f(a+i h)+f(b)). $

Hàm `TichPhanHinhThang` nhận một hàm số `fx`, hai đầu mút và số đoạn nguyên dương. Hàm chỉ tính tại các nút, nên vòng lặp cũng dùng được khi `fx` nhận từng giá trị vô hướng.

=== Ý b. Áp dụng cho hàm được giao

Với $f(x)=x^3 sin x$, $a=0$, $b=1$ và $N=10$, ta có $h=0.1$. Bảng dưới đây ghi các giá trị nút và trọng số để tính theo cả hai công thức.

#bang(
  ([$i$], [$x_i$], [$f(x_i)$], [Trọng số hình thang], [Trọng số Simpson]),
  (
    ([0], [0.0], [0.000000000000], [1], [1]),
    ([1], [0.1], [0.000099833417], [2], [4]),
    ([2], [0.2], [0.001589354646], [2], [2]),
    ([3], [0.3], [0.007979045580], [2], [4]),
    ([4], [0.4], [0.024922773908], [2], [2]),
    ([5], [0.5], [0.059928192326], [2], [4]),
    ([6], [0.6], [0.121962774253], [2], [2]),
    ([7], [0.7], [0.220966666723], [2], [4]),
    ([8], [0.8], [0.367286318541], [2], [2]),
    ([9], [0.9], [0.571045317118], [2], [4]),
    ([10], [1.0], [0.841470984808], [1], [1]),
  ),
  columns: (0.95cm, 1.05cm, 1.25fr, 1fr, 1fr),
)

Hai giá trị đầu mút và tổng chín giá trị bên trong đoạn bằng

$ f(0)=0, quad f(1)=0.841470984808, $
$ sum_(i=1)^9 f(x_i)=1.375780276511. $

Thay các giá trị vừa tính vào công thức hình thang ghép được

$ T_10=0.1/2 (0+0.841470984808+2(1.375780276511)) $
$ T_10=0.179651576891. $

Đề yêu cầu dùng `quad` để lấy giá trị đối chiếu. Biểu thức `@(x) x.^3.*sin(x)` cho phép hàm nhận đối số vectơ. Với dung sai điều khiển sai số đặt bằng $10^(-12)$, MATLAB cho kết quả

$ I_("quad") approx 0.177098574917. $
$ e_T=T_10-I_("quad") approx 0.002553001974, $
$ E_(a,T)=abs(e_T), quad E_(r,T)=abs(e_T/I_("quad")) times 100%. $

=== Mã MATLAB: `TichPhanHinhThang.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 9.
  #codly-offset(offset: 0)
  ```matlab
  function y = TichPhanHinhThang(fx,a,b,N)
  assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
  h = (b-a)/N;
  tong = fx(a)+fx(b);
  for i = 1:N-1
      tong = tong+2*fx(a+i*h);
  end
  y = h*tong/2;
  end
  ```
]

#giaithich((
  ([1], [Khai báo hàm hình thang với N đoạn con bằng nhau.]),
  ([2], [Kiểm tra số đoạn là số nguyên dương.]),
  ([3], [Tính độ rộng của mỗi đoạn con.]),
  ([4], [Khởi tạo tổng bằng hai giá trị đầu mút với trọng số một.]),
  ([5], [Duyệt tất cả các nút bên trong khoảng tích phân.]),
  ([6], [Cộng giá trị hàm tại nút với trọng số hai.]),
  ([7], [Hoàn tất tổng có trọng số.]),
  ([8], [Nhân tổng với hệ số của quy tắc hình thang.]),
  ([9], [Trả giá trị tích phân gần đúng.]),
))

= Bài tập 3. Tích phân bằng công thức Simpson

== Trả lời câu hỏi và lời giải ý a–b

=== Ý a. Công thức và quy ước số đoạn

Quy tắc Simpson trong bài giảng lấy tích phân của đa thức Newton tiến bậc hai trên từng cặp đoạn đều nhau. Xét ba nút $x_(2j)$, $x_(2j+1)$, $x_(2j+2)$ và đặt $g_k=f(x_(2j+k))$ với $k=0,1,2$. Biến chuẩn hóa $t=(x-x_(2j))/h$ nhận các giá trị $0,1,2$ tại ba nút. Hai sai phân tiến tại nút đầu là

$ Delta g_0=g_1-g_0, quad Delta^2 g_0=g_2-2g_1+g_0. $

Đa thức Newton tiến theo biến $t$ có dạng

$ p_2(t)=g_0+t Delta g_0+t(t-1)/2 Delta^2 g_0. $

Vì $dif x=h dif t$, tích phân của đa thức trên cặp đoạn bằng

$
  Q_j & = h integral_0^2 p_2(t) dif t \
      & = h (2g_0+2 Delta g_0+(Delta^2 g_0)/3) \
      & = h/3 (g_0+4 g_1+g_2).
$

Ghép các cặp đoạn. Nút ở giữa mỗi cặp có trọng số bốn, còn nút chung của hai cặp có trọng số hai. Khi $N$ là tổng số đoạn con và là số chẵn, quy tắc ghép có dạng

$
  S_N=h/3 (f(a)+f(b)+4 sum_(i=1, i "lẻ")^(N-1) f(x_i)+2 sum_(i=2, i "chẵn")^(N-2) f(x_i)).
$
Ở đây $h=(b-a)/N$, $N=2,4,6,dots$.

Phần thực hành quy định đối số $N$ là số đoạn con. Do đó $N=10$ tương ứng với mười đoạn, mười một nút và năm cặp Simpson. Trong biểu thức bước lưới $h=(b-a)/(2N)$ ở phần lý thuyết (tr. 45), chữ $N$ chỉ số cặp đoạn. Các giới hạn tổng trong lời giải được viết theo số đoạn con, đúng với quy ước của hàm.

=== Ý b. Thay số với mười đoạn con

Dùng lại bảng ở Bài tập 2 để tính riêng tổng của các nút lẻ và tổng của các nút chẵn bên trong.

$ F_("lẻ")=f(0.1)+f(0.3)+f(0.5)+f(0.7)+f(0.9)=0.860019055163, $
$ F_("chẵn")=f(0.2)+f(0.4)+f(0.6)+f(0.8)=0.515761221348. $

Nhân hai tổng với các trọng số tương ứng rồi thay vào công thức Simpson ghép.

$ 4 F_("lẻ")=3.440076220652, quad 2 F_("chẵn")=1.031522442696. $
$ S_10=0.1/3 (0.841470984808+3.440076220652+1.031522442696) $
$ S_10=0.177102321605. $

Tính sai số so với giá trị đối chiếu từ `quad`.

$ e_S=S_10-I_("quad") approx 0.000003746688, $
$ E_(a,S)=abs(e_S), quad E_(r,S)=abs(e_S/I_("quad")) times 100%. $

Theo quy ước đếm cặp của phần lý thuyết, mười cặp tương ứng với hai mươi đoạn con và $h=0.05$. Lời gọi `TichPhanSimpson(fx,0,1,20)` cho giá trị đối chiếu $S_20=0.177098806914$.

#bang(
  ([Phương pháp], [Giá trị tích phân], [Sai số tuyệt đối], [Sai số tương đối]),
  (
    (
      [Hình thang],
      [0.179651576891],
      [$2.553001974 times 10^(-3)$],
      [1.44157116%],
    ),
    ([Simpson], [0.177102321605], [$3.746688188 times 10^(-6)$], [0.00211559%]),
  ),
  columns: (1fr, 1.25fr, 1.3fr, 1fr),
)

Cùng mười đoạn con, sai số tuyệt đối của hình thang lớn gấp khoảng 681 lần sai số của Simpson. Cả hai quy tắc đều cho giá trị lớn hơn kết quả `quad`.

=== Mã MATLAB: `TichPhanSimpson.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function y = TichPhanSimpson(fx,a,b,N)
  assert(isscalar(N) && N >= 2 && N == fix(N) && mod(N,2) == 0,...
      'N phải là số nguyên dương chẵn.');
  h = (b-a)/N;
  tong = fx(a)+fx(b);
  for i = 1:N-1
      if mod(i,2) == 1
          tong = tong+4*fx(a+i*h);
      else
          tong = tong+2*fx(a+i*h);
      end
  end
  ```
]

#giaithich((
  ([1], [Khai báo quy tắc Simpson với N là tổng số đoạn con.]),
  ([2], [Kiểm tra N là số nguyên chẵn và có ít nhất hai đoạn con.]),
  ([3], [Thông báo khi không thể ghép các đoạn thành từng cặp Simpson.]),
  ([4], [Chia khoảng tích phân thành đúng N đoạn con.]),
  ([5], [Lấy hai đầu mút với trọng số một.]),
  ([6], [Duyệt các chỉ số nút nội bộ.]),
  ([7], [Kiểm tra chỉ số nút là số lẻ.]),
  ([8], [Gán trọng số bốn cho nút lẻ.]),
  ([9], [Xử lý nút có chỉ số chẵn.]),
  ([10], [Gán trọng số hai cho nút chẵn bên trong.]),
  ([11], [Hoàn tất lựa chọn trọng số.]),
  ([12], [Kết thúc tổng theo các nút.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 14.
  #codly-offset(offset: 12)
  ```matlab
  y = h*tong/3;
  end
  ```
]

#giaithich((
  ([13], [Nhân tổng với hệ số Simpson.]),
  ([14], [Trả tích phân gần đúng.]),
))

= Chương trình chạy và kết quả minh họa

Chạy `run_all_lab7` để thực hiện hai cách tính đạo hàm, hai quy tắc tích phân và phép đối chiếu bằng `quad`. Phần lập đa thức và lấy đạo hàm dùng các phép toán ký hiệu của Symbolic Math Toolbox.

=== Mã MATLAB: `run_all_lab7.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function S = run_all_lab7()
  x = [0.1 0.3 0.5 0.7 0.9];
  y = [0.1002 0.3047 0.5236 0.7754 1.1198];
  h = 0.2; x0 = 0.5;
  S.central = (y(4)-y(2))/(2*h);
  [p,dp,S.lagrange] = DaoHamLagrange(x,y,x0);
  S.exactDerivative = 1/sqrt(1-x0^2);
  S.derivativeErrors = [S.central S.lagrange]-S.exactDerivative;
  S.p = char(p); S.dp = char(dp);
  fx = @(t) t.^3.*sin(t);
  S.trapezoid = TichPhanHinhThang(fx,0,1,10);
  S.simpson = TichPhanSimpson(fx,0,1,10);
  ```
]

#giaithich((
  ([1], [Khai báo chương trình giải toàn bộ ba bài tập đạo hàm và tích phân.]),
  ([2], [Nhập năm nút cho hàm arcsin.]),
  ([3], [Giữ nguyên tung độ đã làm tròn của đề.]),
  ([4], [Chọn bước nút và vị trí tính đạo hàm.]),
  (
    [5],
    [Xấp xỉ đạo hàm cấp một bằng sai phân trung tâm có sai số cắt cụt bậc hai.],
  ),
  ([6], [Tính đạo hàm từ đa thức Lagrange qua cả năm nút.]),
  ([7], [Tính giá trị đạo hàm chính xác để so sánh.]),
  ([8], [Tính sai số có dấu của hai cách xấp xỉ đạo hàm.]),
  ([9], [Lưu biểu thức đa thức và đạo hàm dưới dạng chuỗi.]),
  (
    [10],
    [Khai báo hàm tích phân với phép toán theo từng phần tử để quad gọi được.],
  ),
  ([11], [Tính hình thang với đúng mười đoạn con.]),
  ([12], [Tính Simpson với mười đoạn con, tương ứng năm cặp.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 24.
  #codly-offset(offset: 12)
  ```matlab
  S.simpson20 = TichPhanSimpson(fx,0,1,20);
  S.quad = quad(fx,0,1,1e-12);
  S.quadErrors = [S.trapezoid S.simpson]-S.quad;
  S.nodes = 0:0.1:1; S.values = fx(S.nodes);
  disp(p); disp(dp); disp(S);
  xx = linspace(0.1,0.9,400);
  pp = double(subs(p,'t',xx));
  VeDoThi({x,xx,xx},{y,pp,asin(xx)},{'ko','b-','r--'},...
      {'Dữ liệu','Đa thức Lagrange','Hàm arcsin'},'lab7_dathuc.png');
  xx = linspace(0,1,400);
  VeDoThi({xx,S.nodes},{fx(xx),S.values},{'b-','ko'},...
      {'Hàm dưới dấu tích phân','Nút chia'},'lab7_tichphan.png');
  ```
]

#giaithich((
  ([13], [Tính thêm cách hiểu mười cặp đoạn của phần lý thuyết để đối chiếu.]),
  ([14], [Dùng đúng hàm quad mà đề yêu cầu để tạo giá trị đối chiếu số.]),
  ([15], [Tính sai số có dấu của hai quy tắc so với quad.]),
  ([16], [Lưu đủ mười một nút của phép tích phân để lập bảng.]),
  ([17], [In đa thức, đạo hàm và các giá trị tính được.]),
  ([18], [Tạo lưới cho hình nội suy hàm arcsin.]),
  ([19], [Tính đa thức ký hiệu trên lưới vẽ.]),
  ([20], [Vẽ dữ liệu, đa thức và hàm arcsin trên cùng hệ trục.]),
  ([21], [Gán chú giải và tên hình minh họa đạo hàm.]),
  ([22], [Tạo lưới dày trên miền tích phân.]),
  ([23], [Vẽ hàm tích phân cùng các nút được dùng trong hai quy tắc.]),
  ([24], [Lưu hình minh họa miền và các nút tích phân.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 25.
  #codly-offset(offset: 24)
  ```matlab
  end
  ```
]

#giaithich((
  ([25], [Trả kết quả Bài 7.]),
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
  ([10], [Ghi nhãn màu đen cho trục hoành và trục tung.]),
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
  image("assets/lab7_tichphan.png", width: 100%),
  [Hàm dưới dấu tích phân trên đoạn từ 0 đến 1 và mười một nút dùng cho mười đoạn con. Các trọng số của hai quy tắc được ghi trong bảng tính.],
)

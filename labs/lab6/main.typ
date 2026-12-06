#import "../style_lab5_8.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(6, "HỒI QUY BÌNH PHƯƠNG TỐI THIỂU")


= Bài tập 1. Hồi quy tuyến tính

== Trả lời câu hỏi và lời giải ý a–c

Theo phần “Hồi quy bình phương tối thiểu” của _Giáo trình thực hành Phương pháp tính 2026_, mô hình cần tìm là $hat(y)=a_0+a_1 x$. Hai hệ số của đường thẳng được chọn sao cho tổng bình phương phần dư nhỏ nhất. Dấu chấm được dùng làm dấu thập phân trong toàn bộ bảng số và mã MATLAB.

#bang(
  ([$i$], [$x_i$], [$y_i$], [$x_i^2$], [$x_i y_i$]),
  (
    ([1], [1], [1], [1], [1]),
    ([2], [2], [1.5], [4], [3]),
    ([3], [3], [2], [9], [6]),
    ([4], [4], [3], [16], [12]),
    ([5], [5], [4], [25], [20]),
    ([6], [6], [5], [36], [30]),
    ([7], [7], [8], [49], [56]),
    ([8], [8], [10], [64], [80]),
    ([9], [9], [13], [81], [117]),
  ),
)

=== Ý a. Công thức bình phương tối thiểu

Gọi phần dư ở điểm đo thứ $i$ là $e_i=y_i-a_0-a_1x_i$. Để cực tiểu hóa tổng bình phương phần dư $S_r$, đặt hai đạo hàm riêng theo $a_0$ và $a_1$ bằng không.

$ S_r=sum_(i=1)^n (y_i-a_0-a_1x_i)^2, $
$ (partial S_r)/(partial a_0)=-2 sum_(i=1)^n (y_i-a_0-a_1x_i)=0, $
$ (partial S_r)/(partial a_1)=-2 sum_(i=1)^n x_i (y_i-a_0-a_1x_i)=0. $

Chuyển các hạng chứa hệ số sang cùng vế để lập hệ phương trình chuẩn.

$ mat(n, sum x_i; sum x_i, sum x_i^2) vec(a_0, a_1)=vec(sum y_i, sum x_i y_i). $

Từ phương trình đầu, $a_0$ được biểu diễn theo $a_1$ và hai giá trị trung bình. Thay vào phương trình thứ hai cho công thức của $a_1$ trong bài giảng.

$ a_1=(n sum x_i y_i-(sum x_i)(sum y_i))/(n sum x_i^2-(sum x_i)^2), $
$
  a_0=overline(y)-a_1 overline(x), quad overline(x)=(sum x_i)/n, quad overline(y)=(sum y_i)/n.
$

Để xác định duy nhất đường thẳng, mẫu số phải dương. Điều này đòi hỏi có ít nhất hai hoành độ khác nhau. Hàm `HoiQuyTuyenTinh(x,y)` trả lần lượt hệ số góc, hệ số tự do và $r^2$ theo giao diện của đề.

=== Ý b. Tính hệ số từ bảng dữ liệu

Cộng lần lượt các cột của bảng dữ liệu.

$ n=9, quad sum x_i=45, quad sum y_i=47.5, $
$ sum x_i^2=285, quad sum x_i y_i=325. $

Thay các tổng trên vào hệ phương trình chuẩn.

$ mat(9, 45; 45, 285) vec(a_0, a_1)=vec(47.5, 325). $

Tính hai giá trị trung bình và mẫu số $D$, sau đó tìm hệ số góc và hệ số tự do.

$ overline(x)=45/9=5, quad overline(y)=47.5/9=95/18, $
$ D=9(285)-45^2=540, $
$ a_1=(9(325)-45(47.5))/540=787.5/540=35/24 approx 1.458333333, $
$ a_0=95/18-(35/24)(5)=-145/72 approx -2.013888889. $

Thay hai hệ số vào phương trình của đường thẳng.

$ hat(y)=-145/72+35/24 x approx -2.013888889+1.458333333x. $

Tính từng dự báo theo đường thẳng rồi lấy giá trị đo trừ dự báo để được phần dư.

#block(breakable: false)[
  #bang(
    ([$x_i$], [$y_i$], [$hat(y)_i$], [$e_i$], [$e_i^2$]),
    (
      ([1], [1], [-0.5555556], [1.5555556], [2.4197531]),
      ([2], [1.5], [0.9027778], [0.5972222], [0.3566744]),
      ([3], [2], [2.3611111], [-0.3611111], [0.1304012]),
      ([4], [3], [3.8194444], [-0.8194444], [0.6714892]),
      ([5], [4], [5.2777778], [-1.2777778], [1.6327160]),
      ([6], [5], [6.7361111], [-1.7361111], [3.0140818]),
      ([7], [8], [8.1944444], [-0.1944444], [0.0378086]),
      ([8], [10], [9.6527778], [0.3472222], [0.1205633]),
      ([9], [13], [11.1111111], [1.8888889], [3.5679012]),
    ),
    columns: (1.10cm, 1.10cm, 1fr, 1fr, 1fr),
  )
]

Tại $x=1$, dự báo bằng $-5/9$ nên $e_1=1-(-5/9)=14/9$. Tại $x=9$, dự báo bằng $100/9$ nên $e_9=13-100/9=17/9$. Cộng bình phương của cả chín phần dư cho $S_r$. Để tính $S_t$, khai triển tổng bình phương độ lệch quanh trung bình và dùng $sum_(i=1)^9 y_i^2=1561/4$.

$ S_r=sum_(i=1)^9 e_i^2=1721/144 approx 11.9513888889, $
$
  S_t & = sum_(i=1)^9 (y_i-overline(y))^2 \
      & = 1561/4-(47.5)^2/9=1256/9 approx 139.5555555556.
$

Hệ số $r^2$ của giáo trình đo phần biến thiên được đường thẳng giải thích khi $S_t>0$.

$ r^2=(S_t-S_r)/S_t=1-(1721/144)/(1256/9)=18375/20096 approx 0.9143610669. $

Mô hình giải thích khoảng $91.44%$ tổng biến thiên trên bộ dữ liệu này, tức mức khớp khá cao. Phần dư dương ở hai đầu và âm ở nhiều điểm giữa cho thấy số đo còn có xu hướng cong. Tại $x=1$, mô hình cho dự báo âm trong khi giá trị đo bằng $1$.

=== Ý c. Đồ thị đường thẳng và điểm đo

Các điểm đo và đường hồi quy được vẽ trên cùng một hệ trục. Chênh lệch theo phương đứng giữa một điểm đo và đường thẳng là phần dư có dấu tại hoành độ của điểm đó.

#hinh(
  image("assets/lab6_tuyentinh.png", width: 100%),
  [Đường hồi quy tuyến tính và chín điểm đo. Phần dư đổi dấu theo vùng cho thấy đường thẳng còn bỏ sót độ cong của dữ liệu.],
)

=== Mã MATLAB: `HoiQuyTuyenTinh.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function [a1,a0,r2] = HoiQuyTuyenTinh(x,y)
  n = numel(x);
  assert(n >= 2 && numel(y) == n,'Dữ liệu không hợp lệ.');
  sumx = 0; sumy = 0; sumxy = 0; sumx2 = 0;
  for i = 1:n
      sumx = sumx+x(i);
      sumy = sumy+y(i);
      sumxy = sumxy+x(i)*y(i);
      sumx2 = sumx2+x(i)^2;
  end
  D = n*sumx2-sumx^2;
  assert(D > 0,'Hoành độ phải có ít nhất hai giá trị khác nhau.');
  ```
]

#giaithich((
  (
    [1],
    [Trả hệ số góc, hệ số tự do và r bình phương theo thứ tự của đề.],
  ),
  ([2], [Lấy số cặp dữ liệu.]),
  ([3], [Kiểm tra đủ dữ liệu và hai mảng cùng số phần tử.]),
  ([4], [Khởi tạo bốn tổng cần cho hệ phương trình chuẩn.]),
  ([5], [Duyệt từng cặp số liệu.]),
  ([6], [Cộng hoành độ vào tổng.]),
  ([7], [Cộng tung độ vào tổng.]),
  ([8], [Cộng tích hoành độ và tung độ.]),
  ([9], [Cộng bình phương hoành độ.]),
  ([10], [Hoàn tất các tổng dữ liệu.]),
  ([11], [Tính mẫu số của công thức hệ số góc.]),
  ([12], [Dừng nếu các hoành độ không đủ phân biệt để xác định đường thẳng.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 24.
  #codly-offset(offset: 12)
  ```matlab
  xm = sumx/n; ym = sumy/n;
  a1 = (n*sumxy-sumx*sumy)/D;
  a0 = ym-a1*xm;
  st = 0; sr = 0;
  for i = 1:n
      st = st+(y(i)-ym)^2;
      sr = sr+(y(i)-a0-a1*x(i))^2;
  end
  if st == 0
      r2 = NaN;
  else
      r2 = (st-sr)/st;
  ```
]

#giaithich((
  ([13], [Tính trung bình của hai biến.]),
  (
    [14],
    [Tính hệ số góc theo công thức bình phương tối thiểu trong bài giảng.],
  ),
  ([15], [Tính hệ số tự do từ hai giá trị trung bình.]),
  ([16], [Khởi tạo tổng bình phương toàn phần và tổng bình phương phần dư.]),
  ([17], [Duyệt dữ liệu lần thứ hai để đánh giá mô hình.]),
  ([18], [Cộng độ lệch bình phương của dữ liệu so với trung bình.]),
  ([19], [Cộng độ lệch bình phương của dữ liệu so với mô hình.]),
  ([20], [Hoàn tất tính hai tổng bình phương.]),
  ([21], [Xét trường hợp tất cả tung độ bằng nhau.]),
  ([22], [Báo r bình phương không xác định vì mẫu số bằng không.]),
  ([23], [Xử lý trường hợp dữ liệu có biến thiên.]),
  ([24], [Tính chỉ số đánh giá theo đúng công thức của giáo trình.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 25 đến 26.
  #codly-offset(offset: 24)
  ```matlab
  end
  end
  ```
]

#giaithich((
  ([25], [Kết thúc điều kiện cho chỉ số đánh giá.]),
  ([26], [Trả các hệ số hồi quy và r bình phương.]),
))

=== Mã MATLAB: `bai1_tuyentinh.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function S = bai1_tuyentinh()
  x = 1:9;
  y = [1 1.5 2 3 4 5 8 10 13];
  [S.a1,S.a0,S.r2] = HoiQuyTuyenTinh(x,y);
  S.predicted = S.a0+S.a1*x;
  S.residual = y-S.predicted;
  S.Sr = sum(S.residual.^2);
  S.St = sum((y-mean(y)).^2);
  disp(table(x',y',S.predicted',S.residual'));
  xx = linspace(1,9,400);
  VeDoThi({x,xx},{y,S.a0+S.a1*xx},{'ko','b-'},...
      {'Dữ liệu đo','Hồi quy tuyến tính'},'lab6_tuyentinh.png');
  ```
]

#giaithich((
  ([1], [Khai báo chương trình giải Bài tập 1 của Bài 6.]),
  ([2], [Nhập chín hoành độ từ một đến chín.]),
  ([3], [Nhập chín giá trị đo đúng theo đề.]),
  ([4], [Tính hai hệ số và chỉ số đánh giá mô hình tuyến tính.]),
  ([5], [Tính tung độ dự báo tại các điểm đo.]),
  ([6], [Tính phần dư có dấu tại từng điểm.]),
  ([7], [Tính tổng bình phương phần dư.]),
  ([8], [Tính tổng bình phương độ lệch so với trung bình.]),
  ([9], [In bảng dữ liệu, dự báo và phần dư để kiểm tra.]),
  ([10], [Tạo lưới để vẽ đường thẳng hồi quy.]),
  ([11], [Truyền các điểm đo và đường thẳng vào cùng một hình.]),
  ([12], [Ghi chú giải và tên tệp hình.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13.
  #codly-offset(offset: 12)
  ```matlab
  end
  ```
]

#giaithich((
  ([13], [Trả kết quả Bài tập 1.]),
))

= Bài tập 2. Hồi quy mô hình lũy thừa

== Trả lời câu hỏi và lời giải ý a–c

Công thức $y=a x^b$, được gọi là “hồi quy hàm mũ” trong đề, là mô hình lũy thừa ở phần hồi quy phi tuyến của giáo trình.

=== Ý a. Tuyến tính hóa và tìm hệ số

Các $x_i$ và $y_i$ đều dương. Áp dụng logarit cơ số $10$ cho hai vế với $a>0$.

$ y=a x^b => log_10 y=log_10 a+b log_10 x. $

Đặt $X=log_10 x$, $Y=log_10 y$, $A_0=log_10 a$ và $A_1=b$ để đưa mô hình về dạng đường thẳng.

$ Y=A_0+A_1 X, quad a=10^(A_0), quad b=A_1. $

Bảng ghi các cặp dữ liệu trước và sau khi lấy logarit. Các giá trị trong bảng được làm tròn để trình bày. Khi tính tổng, chương trình dùng trực tiếp kết quả của `log10`.

#block(breakable: false)[
  #bang(
    ([$x_i$], [$y_i$], [$X_i$], [$Y_i$]),
    (
      ([2.5], [13], [0.397940009], [1.113943352]),
      ([3.5], [11], [0.544068044], [1.041392685]),
      ([5], [8.5], [0.698970004], [0.929418926]),
      ([6], [8.2], [0.778151250], [0.913813852]),
      ([7.5], [7], [0.875061263], [0.845098040]),
      ([10], [6.2], [1.000000000], [0.792391689]),
      ([12.5], [5.2], [1.096910013], [0.716003344]),
      ([15], [4.8], [1.176091259], [0.681241237]),
      ([17.5], [4.6], [1.243038049], [0.662757832]),
      ([20], [4.3], [1.301029996], [0.633468456]),
    ),
  )
]

Cộng hai cột biến đổi, bình phương cột $X_i$ và tích hai cột để lập hệ chuẩn.

$ n=10, quad sum X_i=9.111259887548, quad sum Y_i=8.329529413347, $
$ sum X_i^2=9.138401803873, quad sum X_i Y_i=7.137084464789. $

Dùng hai mảng $X,Y$ làm đầu vào của hàm hồi quy tuyến tính ở Bài tập 1. Thay các tổng vào công thức của hệ số góc.

$
  A_1 & approx (10(7.137084464789)-(9.111259887548)(8.329529413347)) /
        (10(9.138401803873)-(9.111259887548)^2) \
      & approx (-4.521662578092)/(8.368961300290) approx -0.540289579059.
$
$
  A_0 & = overline(Y)-A_1 overline(X) approx (8.329529413347)/10-A_1 (9.111259887548)/10 \
  & approx 1.325224818268.
$

Đổi về các hệ số của mô hình lũy thừa.

$ a=10^(A_0) approx 21.1458339855, quad b approx -0.540289579059. $
$ hat(y) approx 21.1458339855 x^(-0.540289579059), quad x>0. $

Hệ số $b$ âm phù hợp với chiều giảm của số liệu khi $x$ tăng. Phép hồi quy được thực hiện trên biến phụ thuộc $Y=log_10 y$. Do đó dùng sai khác trong miền logarit để tính $S_r$ và $S_t$ của đường thẳng.

$
  S_(r,"log") & = sum_(i=1)^10 (Y_i-A_0-A_1X_i)^2 approx 0.00119299734484, \
  S_(t,"log") & = sum_(i=1)^10 (Y_i-overline(Y))^2 approx 0.245493714441.
$

$ r_("log")^2=(S_(t,"log")-S_(r,"log"))/S_(t,"log") approx 0.995140415926. $

Thay từng $x_i$ vào mô hình lũy thừa để kiểm tra phần dư sau khi đổi về biến gốc $y$.

#bang(
  ([$x_i$], [$y_i$], [$hat(y)_i$], [$y_i-hat(y)_i$]),
  (
    ([2.5], [13], [12.88908176], [0.11091824]),
    ([3.5], [11], [10.74658613], [0.25341387]),
    ([5], [8.5], [8.86295632], [-0.36295632]),
    ([6], [8.2], [8.03152114], [0.16847886]),
    ([7.5], [7], [7.11931709], [-0.11931709]),
    ([10], [6.2], [6.09446012], [0.10553988]),
    ([12.5], [5.2], [5.40226357], [-0.20226357]),
    ([15], [4.8], [4.89547646], [-0.09547646]),
    ([17.5], [4.6], [4.50426895], [0.09573105]),
    ([20], [4.3], [4.19075112], [0.10924888]),
  ),
)

Áp dụng cùng công thức cho các phần dư và tung độ trong miền gốc, với $overline(y)=7.28$.

$
  S_(r,"gốc") & = sum_(i=1)^10 (y_i-a x_i^b)^2 approx 0.33314515813, \
  S_(t,"gốc") & = sum_(i=1)^10 (y_i-7.28)^2=76.676.
$
$ r_("gốc")^2=1-S_(r,"gốc")/S_(t,"gốc") approx 0.99565515731. $

Cả hai chỉ số đều gần một trên bộ số liệu này. Chỉ số $r_("log")^2$ đánh giá đường thẳng đối với $Y$. Chỉ số $r_("gốc")^2$ mô tả mức khớp sau khi đổi về $y$.

=== Ý b. Đồ thị trước và sau tuyến tính hóa

Trong miền $(X,Y)$, mô hình hồi quy là một đường thẳng như yêu cầu của đề. Trong miền $(x,y)$ ban đầu, mô hình là đường cong lũy thừa. Hai hình sau trình bày riêng hai miền để không gây nhầm lẫn giữa phép biến đổi và dữ liệu đo.

#hinh(
  image("assets/lab6_logarit.png", width: 100%),
  [Đường thẳng hồi quy trong miền logarit cơ số mười trên hai trục $log_10 x$ và $log_10 y$.],
)

#hinh(
  image("assets/lab6_luythua.png", width: 100%),
  [Mô hình lũy thừa sau khi đổi ngược biến, cùng mười điểm đo trên hệ trục gốc.],
)

=== Ý c. Dự đoán tại $x=9$

Thay $x=9$ vào mô hình đã tìm.

$ hat(y)(9)=21.1458339855 times 9^(-0.540289579059) approx 6.45145295270. $

Để đối chiếu, tính dự báo logarit $hat(Y)_*$ tại $X_*=log_10 9$ rồi đổi về miền gốc.

$ X_*=log_10 9 approx 0.954242509439, $
$ hat(Y)_*=A_0+A_1X_* approx 0.809657534524, quad hat(y)(9)=10^(hat(Y)_*). $

Giá trị dự đoán nằm giữa dự báo tại $x=7.5$ và $x=10$, phù hợp với tính giảm của mô hình trên miền dữ liệu.

=== Mã MATLAB: `bai2_luythua.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function S = bai2_luythua()
  x = [2.5 3.5 5 6 7.5 10 12.5 15 17.5 20];
  y = [13 11 8.5 8.2 7 6.2 5.2 4.8 4.6 4.3];
  assert(all(x > 0) && all(y > 0),'Logarit cần dữ liệu dương.');
  X = log10(x); Y = log10(y);
  [S.A1,S.A0,S.r2log] = HoiQuyTuyenTinh(X,Y);
  S.a = 10^S.A0; S.b = S.A1;
  S.at9 = S.a*9^S.b;
  S.predicted = S.a*x.^S.b;
  S.Sr = sum((y-S.predicted).^2);
  S.St = sum((y-mean(y)).^2);
  S.r2original = (S.St-S.Sr)/S.St;
  ```
]

#giaithich((
  ([1], [Khai báo chương trình giải mô hình lũy thừa của Bài tập 2.]),
  ([2], [Nhập mười hoành độ của bảng số liệu.]),
  ([3], [Nhập mười tung độ tương ứng.]),
  ([4], [Kiểm tra điều kiện để lấy logarit thực.]),
  ([5], [Tuyến tính hóa cả hai biến bằng logarit cơ số mười theo bài giảng.]),
  ([6], [Hồi quy đường thẳng trong miền logarit.]),
  ([7], [Đổi hệ số đường thẳng về hệ số của mô hình lũy thừa.]),
  ([8], [Dự đoán mô hình tại hoành độ chín theo yêu cầu ý c.]),
  ([9], [Tính dự báo tại các hoành độ gốc.]),
  ([10], [Tính tổng bình phương phần dư trong miền dữ liệu gốc.]),
  ([11], [Tính tổng bình phương toàn phần trong miền gốc.]),
  (
    [12],
    [Tính thêm chỉ số trên miền gốc, phân biệt với kết quả hồi quy logarit.],
  ),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 20.
  #codly-offset(offset: 12)
  ```matlab
  disp(table(x',y',X',Y',S.predicted'));
  xx = linspace(min(x),max(x),400);
  VeDoThi({x,xx},{y,S.a*xx.^S.b},{'ko','b-'},...
      {'Dữ liệu đo','Hồi quy lũy thừa'},'lab6_luythua.png');
  XX = linspace(min(X),max(X),400);
  VeDoThi({X,XX},{Y,S.A0+S.A1*XX},{'ko','b-'},...
      {'Dữ liệu logarit','Đường thẳng hồi quy'},'lab6_logarit.png','log10(x)','log10(y)');
  end
  ```
]

#giaithich((
  ([13], [In bảng dữ liệu gốc, dữ liệu biến đổi và dự báo.]),
  ([14], [Tạo lưới dày trong miền dữ liệu.]),
  ([15], [Vẽ các điểm đo cùng đường cong sau khi đổi ngược biến.]),
  ([16], [Đặt chú giải và tên hình trên miền gốc.]),
  ([17], [Tạo lưới cho biến logarit của hoành độ.]),
  ([18], [Vẽ dữ liệu biến đổi cùng đường thẳng hồi quy.]),
  ([19], [Lưu hình với hai trục logarit được ghi nhãn rõ ràng.]),
  ([20], [Trả kết quả Bài tập 2.]),
))

= Chương trình chạy và giải thích phần vẽ hình

Chạy `run_all_lab6` để giải cả hai bài tập. Hàm `VeDoThi` nhận riêng các mảng hoành độ và tung độ của từng đường, nên đường hồi quy có thể dùng lưới dày hơn tập điểm đo. Nhãn trục logarit được truyền rõ trong lời gọi của Bài tập 2.

=== Mã MATLAB: `run_all_lab6.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 5.
  #codly-offset(offset: 0)
  ```matlab
  function S = run_all_lab6()
  S.linear = bai1_tuyentinh();
  S.power = bai2_luythua();
  disp(S.linear); disp(S.power);
  end
  ```
]

#giaithich((
  ([1], [Khai báo chương trình chạy đủ hai bài tập hồi quy.]),
  ([2], [Giải bài hồi quy tuyến tính và tạo hình minh họa.]),
  ([3], [Giải bài hồi quy lũy thừa và tạo hai hình minh họa.]),
  ([4], [Hiển thị các hệ số và kết quả để đối chiếu báo cáo.]),
  ([5], [Kết thúc chương trình Bài 6.]),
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

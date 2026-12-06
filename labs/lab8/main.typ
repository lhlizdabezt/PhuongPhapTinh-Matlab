#import "../style_lab5_8.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(8, "GIẢI GẦN ĐÚNG NGHIỆM PHƯƠNG TRÌNH VI PHÂN")


= Dữ liệu chung của toàn bài thực hành

Phần “Giải gần đúng nghiệm phương trình vi phân” của _Giáo trình thực hành Phương pháp tính 2026_ (tr. 47–52) dùng cùng bài toán giá trị ban đầu cho cả năm bài tập.

$ y'=f(x,y)=(1-x)y, quad y(0)=1, quad 0 <= x <= 5. $

Nghiệm chính xác được đề cung cấp là

$ y_*(x)=e^(x-x^2/2). $

Kiểm tra điều kiện ban đầu và đạo hàm để xác nhận biểu thức đối chiếu.

$ y_*(0)=e^0=1, quad y'_*(x)=(1-x)e^(x-x^2/2)=(1-x)y_*(x). $

Lưới dùng chung có $N=25$ đoạn, bước $h=(5-0)/25=0.2$ và $x_i=0.2i$ với $i=0,1,dots,25$. Có hai mươi sáu nút, bao gồm cả hai đầu mút. Dấu chấm được dùng làm dấu thập phân trong bảng số và MATLAB.

Các hàm trả nghiệm gần đúng tại các nút. Trên đồ thị, đường nối các nút minh họa xu hướng biến thiên của nghiệm.

= Bài tập 1. Phương pháp Ơ-le

== Ý a. Công thức, thuật toán và hai bước đầu

Theo giáo trình, Ơ-le dùng hệ số góc tại đầu đoạn để tính giá trị ở nút kế tiếp.

$ y_(i+1)=y_i+h f(x_i,y_i). $

Thay vế phải của phương trình vào công thức Ơ-le được

$ y_(i+1)=y_i+0.2(1-x_i)y_i=(1.2-0.2x_i)y_i. $

Bước đầu dùng hệ số góc tại $(x_0,y_0)=(0,1)$.

$ f(x_0,y_0)=(1-0)(1)=1, $
$ y_1=1+0.2(1)=1.2, quad x_1=0.2. $

Bước tiếp theo dùng nghiệm gần đúng $y_1=1.2$ tại $x_1=0.2$.

$ f(x_1,y_1)=(1-0.2)(1.2)=0.96, $
$ y_2=1.2+0.2(0.96)=1.392, quad x_2=0.4. $

Lặp công thức đến nút $x_(25)=5$. Chỉ số mảng MATLAB bắt đầu từ 1, nên ở bước `i` cặp `x(i)`, `y(i)` biểu diễn nút toán học $(x_(i-1),y_(i-1))$. Kết quả của bước này được ghi vào `y(i+1)`.

=== Mã MATLAB: `Ole.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 9.
  #codly-offset(offset: 0)
  ```matlab
  function [x,y] = Ole(fxy,xdau,xcuoi,y0,N)
  assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
  h = (xcuoi-xdau)/N;
  x = linspace(xdau,xcuoi,N+1);
  y = zeros(size(x)); y(1) = y0;
  for i = 1:N
      y(i+1) = y(i)+h*fxy(x(i),y(i));
  end
  end
  ```
]

#giaithich((
  ([1], [Khai báo phương pháp Ơ-le theo đúng giao diện của đề.]),
  ([2], [Kiểm tra số đoạn là số nguyên dương.]),
  ([3], [Tính bước lưới từ khoảng khảo sát và số đoạn.]),
  ([4], [Tạo đúng N cộng một nút, bao gồm cả hai đầu mút.]),
  ([5], [Cấp phát mảng nghiệm và gán điều kiện ban đầu.]),
  ([6], [Duyệt các bước từ nút đầu đến nút cuối.]),
  ([7], [Cập nhật nghiệm bằng hệ số góc tại đầu đoạn.]),
  ([8], [Hoàn tất N bước Ơ-le.]),
  ([9], [Trả lưới x và nghiệm gần đúng y.]),
))

== Ý b. Bảng kết quả và đồ thị

#bang(
  ([$i$], [$x_i$], [$y_i$ Ơ-le], [$y_*(x_i)$]),
  (
    ([0], [0.0], [1.000000000], [1.000000000]),
    ([1], [0.2], [1.200000000], [1.197217363]),
    ([2], [0.4], [1.392000000], [1.377127764]),
    ([3], [0.6], [1.559040000], [1.521961556]),
    ([4], [0.8], [1.683763200], [1.616074402]),
    ([5], [1.0], [1.751113728], [1.648721271]),
    ([6], [1.2], [1.751113728], [1.616074402]),
    ([7], [1.4], [1.681069179], [1.521961556]),
    ([8], [1.6], [1.546583645], [1.377127764]),
    ([9], [1.8], [1.360993607], [1.197217363]),
    ([10], [2.0], [1.143234630], [1.000000000]),
    ([11], [2.2], [0.914587704], [0.802518798]),
    ([12], [2.4], [0.695086655], [0.618783392]),
    ([13], [2.6], [0.500462392], [0.458406011]),
    ([14], [2.8], [0.340314426], [0.326279795]),
    ([15], [3.0], [0.217801233], [0.223130160]),
    ([16], [3.2], [0.130680740], [0.146606962]),
    ([17], [3.4], [0.073181214], [0.092550578]),
    ([18], [3.6], [0.038054231], [0.056134763]),
    ([19], [3.8], [0.018266031], [0.032712435]),
    ([20], [4.0], [0.008037054], [0.018315639]),
    ([21], [4.2], [0.003214821], [0.009852796]),
    ([22], [4.4], [0.001157336], [0.005092431]),
    ([23], [4.6], [0.000370347], [0.002528826]),
    ([24], [4.8], [0.000103697], [0.001206538]),
    ([25], [5.0], [0.000024887], [0.000553084]),
  ),
  columns: (0.95cm, 1.05cm, 1fr, 1fr),
)

#hinh(
  image("assets/lab8_ole.png", width: 100%),
  [Nghiệm Ơ-le với bước 0.2 và nghiệm chính xác. Sai khác rõ nhất xuất hiện ở phần giữa khoảng khảo sát.],
)

Tại $x=1$, hệ số góc đầu đoạn bằng không, nên Ơ-le cho cùng giá trị ở $x=1$ và $x=1.2$. Nghiệm chính xác lại giảm sau $x=1$. Đây là một biểu hiện cụ thể của việc chỉ lấy hệ số góc tại đầu đoạn.

= Bài tập 2. Phương pháp hiện ẩn hình thang

== Ý a. Dự báo và lặp hiệu chỉnh

Theo giáo trình, dự báo bằng một bước Ơ-le rồi lặp công thức hình thang đến khi hai giá trị hiệu chỉnh liên tiếp đủ gần. Đặt $z^(0)=y_i+h f(x_i,y_i)$ và lặp với $m=1,2,dots$.

$ z^(m)=y_i+h/2 (f(x_i,y_i)+f(x_(i+1),z^(m-1))). $

Dừng khi $abs(z^(m)-z^(m-1))<=epsilon$ và nhận $y_(i+1)=z^(m)$, trong đó $epsilon=0.001$. Ngưỡng $epsilon$ áp dụng cho chênh lệch giữa hai lần hiệu chỉnh liên tiếp tại cùng một nút.

Thay $f(x,y)=(1-x)y$ và $h=0.2$ vào phương trình lặp được

$ z^(m)=y_i+0.1((1-x_i)y_i+(1-x_(i+1))z^(m-1)). $

Tại bước đầu, dự báo Ơ-le cho $z^(0)=1.2$. Kiểm tra tiêu chuẩn dừng sau mỗi lần hiệu chỉnh.

$ z^(1)=1+0.1(1+0.8(1.2))=1.196, $
$ abs(z^(1)-z^(0))=0.004>0.001, $
$ z^(2)=1+0.1(1+0.8(1.196))=1.19568, $
$ abs(z^(2)-z^(1))=0.00032<=0.001. $

Vì vậy nhận $y_1=1.19568$ và dùng giá trị này để tính dự báo Ơ-le ở bước thứ hai.

$ z^(0)=1.19568+0.2(0.8)(1.19568)=1.3869888. $

Áp dụng lại phép lặp hình thang và kiểm tra độ chênh lệch sau từng lần.

$ z^(1)=1.19568+0.1(0.956544+0.6(1.3869888))=1.374553728, $
$ abs(z^(1)-z^(0))=0.012435072>0.001, $
$ z^(2)=1.19568+0.1(0.956544+0.6(1.374553728))=1.37380762368, $
$ abs(z^(2)-z^(1))=0.00074610432<=0.001. $

Do đó $y_2=1.37380762368$. Các bước sau thực hiện đúng cùng tiêu chuẩn dừng. Khi giá trị nghiệm đã nhỏ ở cuối khoảng, ngưỡng tuyệt đối này có thể cho dừng sớm dù sai số tương đối còn đáng kể.

Trừ hai lần hiệu chỉnh liên tiếp để xác định mức thay đổi trong vòng lặp.

$ z^(m)-z^(m-1)=0.1(1-x_(i+1))(z^(m-1)-z^(m-2)), quad m>=2. $

Vì $0.2<=x_(i+1)<=5$, môđun của hệ số $0.1(1-x_(i+1))$ không vượt quá $0.4$. Do đó chênh lệch giữa hai lần hiệu chỉnh giảm theo cấp số nhân và đạt ngưỡng dừng. Trên 25 bước của bài toán, có 2 bước cần một lần hiệu chỉnh, 11 bước cần hai lần và 12 bước cần ba lần.

=== Mã MATLAB: `HienAnHinhThang.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function [x,y] = HienAnHinhThang(fxy,xdau,xcuoi,y0,N,e)
  assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
  assert(isscalar(e) && e > 0,'Ngưỡng dừng phải dương.');
  h = (xcuoi-xdau)/N;
  x = linspace(xdau,xcuoi,N+1);
  y = zeros(size(x)); y(1) = y0;
  for i = 1:N
      slope = fxy(x(i),y(i));
      z = y(i)+h*slope;
      converged = false;
      for m = 1:10000
          c = z;
  ```
]

#giaithich((
  ([1], [Khai báo phương pháp hiện ẩn hình thang có ngưỡng dừng e.]),
  ([2], [Kiểm tra số đoạn là số nguyên dương.]),
  ([3], [Kiểm tra ngưỡng chênh lệch giữa hai lần hiệu chỉnh.]),
  ([4], [Tính bước lưới từ khoảng khảo sát và số đoạn.]),
  ([5], [Tạo đúng N cộng một nút, bao gồm cả hai đầu mút.]),
  ([6], [Cấp phát mảng nghiệm và gán điều kiện ban đầu.]),
  ([7], [Duyệt các đoạn của lưới.]),
  ([8], [Tính và giữ hệ số góc ở đầu đoạn.]),
  ([9], [Dự báo giá trị ở nút tiếp theo bằng một bước Ơ-le.]),
  ([10], [Khởi tạo cờ nhận biết hiệu chỉnh đã đạt ngưỡng.]),
  (
    [11],
    [Lặp hiệu chỉnh với giới hạn số lần để kiểm soát trường hợp chưa đạt ngưỡng.],
  ),
  ([12], [Lưu giá trị trước lần hiệu chỉnh hiện tại.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 22.
  #codly-offset(offset: 12)
  ```matlab
          z = y(i)+h*(slope+fxy(x(i+1),c))/2;
          if abs(z-c) <= e
              converged = true;
              break;
          end
      end
      assert(converged,'Lặp hiệu chỉnh chưa hội tụ.');
      y(i+1) = z;
  end
  end
  ```
]

#giaithich((
  (
    [13],
    [Lấy trung bình hai hệ số góc theo công thức hình thang trong giáo trình.],
  ),
  ([14], [Kiểm tra chênh lệch liên tiếp theo tiêu chuẩn dừng của đề.]),
  ([15], [Đánh dấu đã thỏa ngưỡng dừng.]),
  ([16], [Dừng lặp hiệu chỉnh tại nút hiện tại.]),
  ([17], [Kết thúc kiểm tra dừng.]),
  ([18], [Hoàn tất vòng lặp hiệu chỉnh.]),
  ([19], [Báo lỗi nếu không đạt ngưỡng sau giới hạn lặp.]),
  ([20], [Ghi nhận giá trị cuối cùng tại nút mới.]),
  ([21], [Hoàn tất toàn bộ lưới.]),
  ([22], [Trả nghiệm hiện ẩn hình thang.]),
))

== Ý b. Kết quả với h = 0.2 và ngưỡng 0.001

#bang(
  ([$x_i$], [Hình thang], [$y_*(x_i)$]),
  (
    ([0.0], [1.000000000], [1.000000000]),
    ([0.2], [1.195680000], [1.197217363]),
    ([0.4], [1.373807624], [1.377127764]),
    ([0.6], [1.516947388], [1.521961556]),
    ([0.8], [1.609833110], [1.616074402]),
    ([1.0], [1.642029772], [1.648721271]),
    ([1.2], [1.609845989], [1.616074402]),
    ([1.4], [1.516968436], [1.521961556]),
    ([1.6], [1.373853507], [1.377127764]),
    ([1.8], [1.195754612], [1.197217363]),
    ([2.0], [1.000129158], [1.000000000]),
    ([2.2], [0.803623781], [0.802518798]),
    ([2.4], [0.620367471], [0.618783392]),
    ([2.6], [0.459981933], [0.458406011]),
    ([2.8], [0.327530246], [0.326279795]),
    ([3.0], [0.223925879], [0.223130160]),
    ([3.2], [0.146969541], [0.146606962]),
    ([3.4], [0.092588835], [0.092550578]),
    ([3.6], [0.055982587], [0.056134763]),
    ([3.8], [0.032485522], [0.032712435]),
    ([4.0], [0.018091837], [0.018315639]),
    ([4.2], [0.009352756], [0.009852796]),
    ([4.4], [0.004586741], [0.005092431]),
    ([4.6], [0.002127661], [0.002528826]),
    ([4.8], [0.001135320], [0.001206538]),
    ([5.0], [0.000594908], [0.000553084]),
  ),
  columns: (1.2cm, 1fr, 1fr),
)

#hinh(
  image("assets/lab8_hinhthang.png", width: 100%),
  [Nghiệm hiện ẩn hình thang, với bước 0.2 và ngưỡng chênh lệch hiệu chỉnh 0.001, so với nghiệm chính xác.],
)

Tại $x=1$, sai số tuyệt đối của nghiệm hình thang xấp xỉ $0.006691498455$. Giá trị này phản ánh sai khác tích lũy so với nghiệm chính xác sau năm bước. Ngưỡng $0.001$ điều khiển riêng quá trình lặp bên trong từng bước.

= Bài tập 3. Phương pháp hiện ẩn trung điểm

== Ý a. Công thức của giáo trình và các bước tính

Phương pháp hiện ẩn trung điểm được gọi là Euler cải tiến trong giáo trình. Hàm `HienAnTrungDiem` dự báo giá trị ở giữa đoạn rồi tính hệ số góc tại đó.

$ y_(i+1/2)=y_i+h/2 f(x_i,y_i), $
$ y_(i+1)=y_i+h f(x_i+h/2,y_(i+1/2)). $

Ở mỗi bước, hàm tính $y_(i+1/2)$ từ cặp đầu đoạn $(x_i,y_i)$ rồi dùng giá trị vừa tính để cập nhật $y_(i+1)$. Mỗi vế phải vì thế chỉ sử dụng các giá trị đã có ở thời điểm tính.

Thay $h=0.2$ và $f(x,y)=(1-x)y$ vào hai công thức trung điểm được

$ y_(i+1/2)=(1+0.1(1-x_i))y_i, $
$ y_(i+1)=y_i+0.2(0.9-x_i)y_(i+1/2). $

Ở bước đầu, giá trị giữa đoạn được tính từ $y_0=1$.

$ y_(1/2)=1+0.1(1)(1)=1.1, $
$ f(0.1,1.1)=0.9(1.1)=0.99, quad y_1=1+0.2(0.99)=1.198. $

Ở bước thứ hai, tính giá trị giữa đoạn từ $y_1=1.198$.

$ y_(3/2)=1.198+0.1(0.8)(1.198)=1.29384, $
$ f(0.3,1.29384)=0.7(1.29384)=0.905688, $
$ y_2=1.198+0.2(0.905688)=1.3791376. $

Trong hàm MATLAB, `ym` lưu giá trị giữa đoạn. Mảng `y` lưu các kết quả tại nút chính.

=== Mã MATLAB: `HienAnTrungDiem.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 10.
  #codly-offset(offset: 0)
  ```matlab
  function [x,y] = HienAnTrungDiem(fxy,xdau,xcuoi,y0,N)
  assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
  h = (xcuoi-xdau)/N;
  x = linspace(xdau,xcuoi,N+1);
  y = zeros(size(x)); y(1) = y0;
  for i = 1:N
      ym = y(i)+h*fxy(x(i),y(i))/2;
      y(i+1) = y(i)+h*fxy(x(i)+h/2,ym);
  end
  end
  ```
]

#giaithich((
  ([1], [Giữ tên hàm hiện ẩn trung điểm theo giáo trình.]),
  ([2], [Kiểm tra số đoạn là số nguyên dương.]),
  ([3], [Tính bước lưới từ khoảng khảo sát và số đoạn.]),
  ([4], [Tạo đúng N cộng một nút, bao gồm cả hai đầu mút.]),
  ([5], [Cấp phát mảng nghiệm và gán điều kiện ban đầu.]),
  ([6], [Duyệt từng bước trên lưới.]),
  ([7], [Dự báo giá trị tại điểm giữa bằng nửa bước Ơ-le.]),
  ([8], [Dùng hệ số góc tại điểm giữa để đi đủ một bước.]),
  ([9], [Hoàn thành các bước của phương pháp trung điểm.]),
  ([10], [Trả lưới và nghiệm gần đúng.]),
))

== Ý b. Bảng kết quả và đồ thị

#bang(
  ([$x_i$], [Trung điểm], [$y_*(x_i)$]),
  (
    ([0.0], [1.000000000], [1.000000000]),
    ([0.2], [1.198000000], [1.197217363]),
    ([0.4], [1.379137600], [1.377127764]),
    ([0.6], [1.525326186], [1.521961556]),
    ([0.8], [1.620506540], [1.616074402]),
    ([1.0], [1.653564873], [1.648721271]),
    ([1.2], [1.620493576], [1.616074402]),
    ([1.4], [1.525208553], [1.521961556]),
    ([1.6], [1.378788532], [1.377127764]),
    ([1.8], [1.197339961], [1.197217363]),
    ([2.0], [0.999060464], [1.000000000]),
    ([2.2], [0.801246492], [0.802518798]),
    ([2.4], [0.617921295], [0.618783392]),
    ([2.6], [0.458497601], [0.458406011]),
    ([2.8], [0.327550686], [0.326279795]),
    ([3.0], [0.225485892], [0.223130160]),
    ([3.2], [0.149722632], [0.146606962]),
    ([3.4], [0.096002152], [0.092550578]),
    ([3.6], [0.059521334], [0.056134763]),
    ([3.8], [0.035736609], [0.032712435]),
    ([4.0], [0.020813001], [0.018315639]),
    ([4.2], [0.011780159], [0.009852796]),
    ([4.4], [0.006493223], [0.005092431]),
    ([4.6], [0.003493354], [0.002528826]),
    ([4.8], [0.001838902], [0.001206538]),
    ([5.0], [0.000949609], [0.000553084]),
  ),
  columns: (1.2cm, 1fr, 1fr),
)

#hinh(
  image("assets/lab8_trungdiem.png", width: 100%),
  [Nghiệm theo công thức trung điểm của giáo trình với bước 0.2. Đường gần đúng bám sát vùng đỉnh hơn nghiệm Ơ-le.],
)

= Bài tập 4. Phương pháp Runge–Kutta bậc bốn

== Ý a. Bốn số gia và phép cập nhật

Trong ký hiệu của giáo trình, mỗi số gia $k_j$ đã bao gồm bước $h$. Nghiệm ở nút kế tiếp bằng giá trị đầu đoạn cộng với trung bình có trọng số của bốn số gia.

$ k_1=h f(x_i,y_i), $
$ k_2=h f(x_i+h/2,y_i+k_1/2), $
$ k_3=h f(x_i+h/2,y_i+k_2/2), $
$ k_4=h f(x_i+h,y_i+k_3), $
$ y_(i+1)=y_i+(k_1+2k_2+2k_3+k_4)/6. $

Ở bước đầu, tính bốn số gia từ $(x_0,y_0)=(0,1)$.

$ k_1=0.2(1-0)(1)=0.2, $
$ k_2=0.2(1-0.1)(1+0.2/2)=0.198, $
$ k_3=0.2(1-0.1)(1+0.198/2)=0.19782, $
$ k_4=0.2(1-0.2)(1+0.19782)=0.1916512. $

Trung bình có trọng số của bốn số gia cho giá trị tại nút mới.

$ y_1=1+(0.2+2(0.198)+2(0.19782)+0.1916512)/6=1.1972152. $

Bước thứ hai dùng $x_1=0.2$ và $y_1=1.1972152$ để tính lại bốn số gia.

$ k_1=0.191554432, quad k_2=0.18101893824, $
$ k_3=0.1802814536768, quad k_4=0.165299598441216. $
$ y_2=1.1972152+(k_1+2k_2+2k_3+k_4)/6 approx 1.377124335712. $

Các bước tiếp theo đều tính lại đủ bốn số gia từ nghiệm tại đầu bước tương ứng. Bảng trình bày giá trị đã làm tròn, còn MATLAB dùng số đầy đủ qua các bước tính.

=== Mã MATLAB: `RK.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function [x,y] = RK(fxy,xdau,xcuoi,y0,N)
  assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
  h = (xcuoi-xdau)/N;
  x = linspace(xdau,xcuoi,N+1);
  y = zeros(size(x)); y(1) = y0;
  for i = 1:N
      k1 = h*fxy(x(i),y(i));
      k2 = h*fxy(x(i)+h/2,y(i)+k1/2);
      k3 = h*fxy(x(i)+h/2,y(i)+k2/2);
      k4 = h*fxy(x(i)+h,y(i)+k3);
      y(i+1) = y(i)+(k1+2*k2+2*k3+k4)/6;
  end
  ```
]

#giaithich((
  ([1], [Khai báo phương pháp Runge–Kutta bậc bốn theo đề.]),
  ([2], [Kiểm tra số đoạn là số nguyên dương.]),
  ([3], [Tính bước lưới từ khoảng khảo sát và số đoạn.]),
  ([4], [Tạo đúng N cộng một nút, bao gồm cả hai đầu mút.]),
  ([5], [Cấp phát mảng nghiệm và gán điều kiện ban đầu.]),
  ([6], [Duyệt từng đoạn của lưới.]),
  ([7], [Tính số gia thứ nhất từ đầu đoạn; k đã bao gồm bước h.]),
  ([8], [Tính số gia thứ hai từ dự báo giữa đoạn bằng k một.]),
  ([9], [Tính số gia thứ ba từ dự báo giữa đoạn bằng k hai.]),
  ([10], [Tính số gia thứ tư từ dự báo tại cuối đoạn.]),
  ([11], [Cộng trung bình có trọng số của bốn số gia vào nghiệm hiện tại.]),
  ([12], [Hoàn thành N bước Runge–Kutta.]),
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
  ([13], [Trả nghiệm gần đúng bậc bốn.]),
))

== Ý b. Bảng kết quả và đồ thị

#bang(
  ([$x_i$], [Runge–Kutta], [$y_*(x_i)$]),
  (
    ([0.0], [1.000000000], [1.000000000]),
    ([0.2], [1.197215200], [1.197217363]),
    ([0.4], [1.377124336], [1.377127764]),
    ([0.6], [1.521957420], [1.521961556]),
    ([0.8], [1.616069910], [1.616074402]),
    ([1.0], [1.648716677], [1.648721271]),
    ([1.2], [1.616069888], [1.616074402]),
    ([1.4], [1.521957218], [1.521961556]),
    ([1.6], [1.377123711], [1.377127764]),
    ([1.8], [1.197213992], [1.197217363]),
    ([2.0], [0.999998368], [1.000000000]),
    ([2.2], [0.802520823], [0.802518798]),
    ([2.4], [0.618791663], [0.618783392]),
    ([2.6], [0.458423141], [0.458406011]),
    ([2.8], [0.326307523], [0.326279795]),
    ([3.0], [0.223168589], [0.223130160]),
    ([3.2], [0.146654256], [0.146606962]),
    ([3.4], [0.092603278], [0.092550578]),
    ([3.6], [0.056188582], [0.056134763]),
    ([3.8], [0.032763230], [0.032712435]),
    ([4.0], [0.018360217], [0.018315639]),
    ([4.2], [0.009889346], [0.009852796]),
    ([4.4], [0.005120534], [0.005092431]),
    ([4.6], [0.002549152], [0.002528826]),
    ([4.8], [0.001220401], [0.001206538]),
    ([5.0], [0.000562020], [0.000553084]),
  ),
  columns: (1.2cm, 1fr, 1fr),
)

#hinh(
  image("assets/lab8_rk.png", width: 100%),
  [Nghiệm Runge–Kutta bậc bốn và nghiệm chính xác với cùng bước 0.2. Sai khác nhỏ ở tỉ lệ hình này được định lượng trong bảng sai số.],
)

= Bài tập 5. Vẽ chung và so sánh độ chính xác

== Đồ thị tổng hợp và tiêu chí so sánh

Cả bốn phương pháp dùng cùng điều kiện ban đầu và cùng lưới 26 nút. Sai số tại mỗi nút được tính từ nghiệm gần đúng và nghiệm chính xác lấy tại đúng tọa độ nút.

Gọi $e_i=y_i-y_*(x_i)$. Dùng sai số tại các nút để tính sai số lớn nhất trên lưới và sai số tại nút cuối.

$ E_("max")=max_(0<=i<=25) abs(e_i), quad E_("cuối")=abs(y_(25)-y_*(5)). $


#hinh(
  image("assets/lab8_sosanh.png", width: 100%),
  [Bốn nghiệm gần đúng trên cùng hệ trục với nghiệm chính xác. Màu và kiểu nét được dùng đồng thời để phân biệt các phương pháp.],
)
#bang(
  ([Phương pháp], [$E_("max")$], [Nút đạt cực đại], [$E_("cuối")$]),
  (
    (
      [Ơ-le],
      [$1.694558802 times 10^(-1)$],
      [1.6],
      [$5.281970226 times 10^(-4)$],
    ),
    (
      [Hình thang],
      [$6.691498455 times 10^(-3)$],
      [1.0],
      [$4.182321144 times 10^(-5)$],
    ),
    (
      [Trung điểm],
      [$4.843602289 times 10^(-3)$],
      [1.0],
      [$3.965244443 times 10^(-4)$],
    ),
    (
      [Runge–Kutta],
      [$5.381927905 times 10^(-5)$],
      [3.6],
      [$8.935843467 times 10^(-6)$],
    ),
  ),
  columns: (1fr, 1.25fr, 0.9fr, 1.25fr),
)

Xét sai số tuyệt đối lớn nhất trên toàn lưới, thứ tự tăng dần là Runge–Kutta, trung điểm, hiện ẩn hình thang và Ơ-le. Ơ-le có sai số lớn nhất khoảng $0.16946$ tại $x=1.6$. Sai số lớn nhất của Runge–Kutta khoảng $0.0000538193$ tại $x=3.6$.

Tại nút cuối $x=5$, sai số của hình thang nhỏ hơn sai số của trung điểm. Thứ tự này khác với kết quả theo sai số cực đại trên toàn lưới. Bảng sau cho biết giá trị của từng nghiệm tại nút cuối.

#bang(
  ([Phương pháp], [$y(5)$ gần đúng], [$y_*(5)$]),
  (
    ([Ơ-le], [0.000024887348], [0.000553084370]),
    ([Hình thang], [0.000594907582], [0.000553084370]),
    ([Trung điểm], [0.000949608814], [0.000553084370]),
    ([Runge–Kutta], [0.000562020214], [0.000553084370]),
  ),
  columns: (1fr, 1fr, 1fr),
)

Trong bài toán đã cho, Runge–Kutta bậc bốn đạt sai số nhỏ nhất theo cả hai chỉ tiêu và dùng bốn lần tính vế phải mỗi bước. Ơ-le dùng một lần, trung điểm dùng hai lần, còn hình thang dùng một lần để dự báo và một lần cho mỗi hiệu chỉnh. Các kết quả so sánh ứng với bước $h=0.2$ và ngưỡng hiệu chỉnh $epsilon=0.001$.

== Chương trình tạo đủ năm đồ thị

Chạy `run_all_lab8` để nhận ma trận nghiệm, bảng sai số, bốn đồ thị riêng và một đồ thị tổng hợp. Các hàm giải phương trình độc lập với phần vẽ hình, nên có thể gọi riêng từng hàm đúng giao diện của đề.

=== Mã MATLAB: `run_all_lab8.m`


#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 1 đến 12.
  #codly-offset(offset: 0)
  ```matlab
  function S = run_all_lab8()
  fxy = @(x,y) (1-x).*y;
  [x,yE] = Ole(fxy,0,5,1,25);
  [~,yH] = HienAnHinhThang(fxy,0,5,1,25,0.001);
  [~,yM] = HienAnTrungDiem(fxy,0,5,1,25);
  [~,yR] = RK(fxy,0,5,1,25);
  S.x = x; S.Y = [yE; yH; yM; yR]';
  S.exact = exp(x-x.^2/2)';
  S.error = S.Y-S.exact;
  S.maxAbs = max(abs(S.error),[],1);
  S.endAbs = abs(S.error(end,:));
  names = {'Ơ-le','Hiện ẩn hình thang','Trung điểm','Runge–Kutta bậc 4'};
  ```
]

#giaithich((
  ([1], [Khai báo chương trình thực hiện đủ năm bài tập phương trình vi phân.]),
  ([2], [Nhập đúng vế phải của phương trình vi phân.]),
  ([3], [Tính nghiệm Ơ-le với bước không phẩy hai.]),
  ([4], [Tính hình thang với ngưỡng hiệu chỉnh không phẩy không không một.]),
  ([5], [Tính nghiệm theo phương pháp trung điểm đã cho.]),
  ([6], [Tính nghiệm Runge–Kutta bậc bốn.]),
  ([7], [Ghép bốn nghiệm thành ma trận, mỗi cột ứng với một phương pháp.]),
  ([8], [Tính nghiệm chính xác tại đúng các nút để so sánh công bằng.]),
  ([9], [Tính sai số có dấu của từng phương pháp tại các nút.]),
  ([10], [Lấy sai số tuyệt đối lớn nhất trên lưới của mỗi phương pháp.]),
  ([11], [Lấy sai số tuyệt đối riêng tại nút cuối.]),
  ([12], [Đặt tên phương pháp cho các chú giải.]),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt, justify: false)
  Dòng 13 đến 24.
  #codly-offset(offset: 12)
  ```matlab
  files = {'lab8_ole.png','lab8_hinhthang.png','lab8_trungdiem.png','lab8_rk.png'};
  xx = linspace(0,5,600); yy = exp(xx-xx.^2/2);
  for k = 1:4
      VeDoThi({xx,x},{yy,S.Y(:,k)'},{'k-','bo-'},...
          {'Nghiệm chính xác',names{k}},files{k});
  end
  VeDoThi({xx,x,x,x,x},{yy,yE,yH,yM,yR},...
      {'k-','r--','b-.','g:','m-'},...
      [{'Nghiệm chính xác'},names],'lab8_sosanh.png');
  disp(table(x',S.Y(:,1),S.Y(:,2),S.Y(:,3),S.Y(:,4),S.exact));
  disp(S.maxAbs); disp(S.endAbs);
  end
  ```
]

#giaithich((
  ([13], [Đặt tên bốn hình riêng theo từng yêu cầu.]),
  ([14], [Tạo đường nghiệm chính xác mịn để tham chiếu trên hình.]),
  ([15], [Tạo hình riêng cho từng phương pháp.]),
  ([16], [Vẽ nghiệm chính xác cùng các nút nghiệm gần đúng.]),
  ([17], [Truyền tên phương pháp và tên hình tương ứng.]),
  ([18], [Hoàn thành bốn hình của Bài tập một đến bốn.]),
  ([19], [Ghép cả bốn nghiệm gần đúng và nghiệm chính xác trên một hình.]),
  ([20], [Chọn cả màu và kiểu nét để phân biệt các đường khi in.]),
  ([21], [Ghi chú giải và lưu hình so sánh theo Bài tập năm.]),
  ([22], [In đủ hai mươi sáu hàng nghiệm để kiểm tra.]),
  ([23], [In hai chỉ tiêu sai số phục vụ nhận xét độ chính xác.]),
  ([24], [Trả toàn bộ kết quả Bài 8.]),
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

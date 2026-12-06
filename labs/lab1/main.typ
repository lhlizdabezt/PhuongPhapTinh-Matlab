#import "../style.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(
  1,
  "CÁC LỆNH CƠ BẢN TRONG MATLAB VÀ ỨNG DỤNG TRONG PHÂN GIẢI MẠCH",
)

= Bài tập 1. Điện áp và công suất trên điện trở

== Trả lời câu hỏi – dữ kiện

Theo _Giáo trình thực hành Phương pháp tính 2026_ (trang 4), điện trở $R=10 "Ω"$, dòng điện lấy từ 0 đến 10 A với bước 1 A. Cần tính điện áp $v$, công suất $P$ và vẽ hai đại lượng theo dòng điện.

== Lời giải từng bước

*Bước 1 — Lập vectơ dòng điện.* Có $(10-0)/1+1=11$ mẫu:
$ i=mat(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10) "A". $

*Bước 2 — Tính điện áp theo định luật Ohm.* Với mỗi giá trị $i_k$:
$ v_k=R i_k=10i_k "V". $

Ví dụ, tại $i=3 "A"$, điện áp bằng $v=10 times 3=30 "V"$.

*Bước 3 — Tính công suất tiêu tán.* Áp dụng đúng công thức giáo trình:
$ P_k=R i_k^2=10i_k^2 "W". $

Tại $i=3 "A"$, $P=10 times 3^2=90 "W"$. Trong MATLAB, `i.^2` bình phương từng phần tử; `i^2` là lũy thừa ma trận nên không phù hợp với vectơ hàng này.

#block(sticky: true)[*Bước 4 — Tổng hợp các kết quả.*]
#figure(
  data-table(
    table.header([*Dòng điện (A)*], [*Điện áp (V)*], [*Công suất (W)*]),
    [0],
    [0],
    [0],
    [1],
    [10],
    [10],
    [2],
    [20],
    [40],
    [3],
    [30],
    [90],
    [4],
    [40],
    [160],
    [5],
    [50],
    [250],
    [6],
    [60],
    [360],
    [7],
    [70],
    [490],
    [8],
    [80],
    [640],
    [9],
    [90],
    [810],
    [10],
    [100],
    [1000],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Điện áp và công suất ở toàn bộ 11 mẫu dòng điện],
)

*Bước 5 — Vẽ và nhận xét.* $v(i)$ là đường thẳng đi qua gốc tọa độ; $P(i)$ tăng theo bình phương dòng điện. Dùng hai ô trong cùng cửa sổ để mỗi đại lượng có trục tung với đơn vị riêng.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai1_ohm.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  R = 10;
  i = 0:1:10;
  v = R*i;
  P = R*i.^2;
  disp([i(:), v(:), P(:)]);
  figure(1);
  subplot(2,1,1);
  plot(i,v,'b-o'); grid on;
  xlabel('Dòng điện i (A)'); ylabel('Điện áp v (V)');
  title('Điện áp trên điện trở 10 Ω');
  subplot(2,1,2);
  plot(i,P,'r-o'); grid on;
  xlabel('Dòng điện i (A)'); ylabel('Công suất P (W)');
  title('Công suất tiêu tán trên điện trở 10 Ω');
  print(gcf,'lab1_bai1.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Xóa biến, xóa cửa sổ lệnh và đóng các hình cũ trước khi chạy."),
  (2, "Gán điện trở 10 Ω."),
  (3, "Tạo 11 mẫu dòng điện từ 0 đến 10 A, cách nhau 1 A."),
  (4, "Tính điện áp cho từng mẫu dòng điện theo định luật Ohm."),
  (5, "Bình phương từng phần tử của i bằng .^ rồi nhân với R."),
  (6, "Đưa ba vectơ về dạng cột và hiển thị bảng i, v, P."),
  (7, "Mở cửa sổ hình thứ nhất."),
  (8, "Chọn ô trên trong bố trí hai hàng, một cột."),
  (9, "Vẽ điện áp bằng đường xanh có dấu tròn và bật lưới."),
  (10, "Ghi tên và đơn vị cho hai trục của đồ thị điện áp."),
  (11, "Đặt tên đồ thị điện áp."),
  (12, "Chọn ô dưới trong cùng cửa sổ."),
  (13, "Vẽ công suất bằng đường đỏ có dấu tròn và bật lưới."),
  (14, "Ghi tên và đơn vị cho hai trục của đồ thị công suất."),
  (15, "Đặt tên đồ thị công suất."),
  (16, "Xuất hình đang mở thành PNG ở độ phân giải 180 dpi."),
))

== Hình kết quả minh họa

#picture(
  "lab1_bai1.png",
  [Điện áp và công suất theo dòng điện, xuất từ mã Bài tập 1],
)

== Kiểm tra kết quả

Khi $i=0$, cả $v$ và $P$ đều bằng 0. Khi $i=10 "A"$, $v=100 "V"$, $P=1000 "W"$. Tại mọi mẫu, phép đối chiếu $P=v i$ cho cùng kết quả với $P=R i^2$.

#pagebreak()
= Bài tập 2. Điện áp khi nạp tụ

== Trả lời câu hỏi – dữ kiện

Theo giáo trình (trang 4), vẽ điện áp $v(t)=10(1-e^(-0.2t))$ với $t=0,1,...,50 "s"$.

== Lời giải từng bước

*Bước 1 — Xác định miền lấy mẫu.*
$ t_k=k "s", quad k=0,1,...,50. $

Vectơ `t = 0:1:50` chứa 51 phần tử. Bước lấy mẫu 1 s được giữ đúng như đề.

*Bước 2 — Thay từng mẫu vào công thức.*
$ v(t_k)=10(1-e^(-0.2t_k)) "V". $

Tại $t=0$, $e^0=1$ nên $v(0)=10(1-1)=0 "V"$. Tại $t=5 "s"$:
$ v(5)=10(1-e^(-1)) approx 6.321206 "V". $

Tại $t=50 "s"$:
$ v(50)=10(1-e^(-10)) approx 9.999546 "V". $

*Bước 3 — Đối chiếu một số mốc trước khi vẽ.*
#figure(
  data-table(
    table.header([*Thời gian (s)*], [*Giá trị mũ*], [*Điện áp (V)*]),
    [0],
    [$e^0$],
    [0,000000],
    [5],
    [$e^(-1)$],
    [6,321206],
    [10],
    [$e^(-2)$],
    [8,646647],
    [20],
    [$e^(-4)$],
    [9,816844],
    [50],
    [$e^(-10)$],
    [9,999546],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Các mốc điện áp nạp để đối chiếu],
)

*Bước 4 — Vẽ dạng sóng.* Hàm `exp` tính hàm mũ cho toàn bộ vectơ. Khi thời gian tăng, $e^(-0.2t)$ giảm về 0 nên điện áp tăng và tiến đến 10 V; tốc độ tăng giảm dần.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai2_tu_nap.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  t = 0:1:50;
  v = 10*(1-exp(-0.2*t));
  disp([t(:),v(:)]);
  figure(1);
  plot(t,v,'b-o'); grid on;
  xlabel('Thời gian t (s)'); ylabel('Điện áp v (V)');
  title('Điện áp nạp của tụ điện');
  axis([0 50 0 10.5]);
  print(gcf,'lab1_bai2.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc và các cửa sổ hình."),
  (2, "Tạo 51 mẫu thời gian từ 0 đến 50 s với bước 1 s."),
  (3, "Tính hàm mũ tại từng mẫu rồi tính điện áp nạp đúng công thức đề."),
  (4, "Hiển thị các cặp thời gian và điện áp ở dạng hai cột."),
  (5, "Tạo cửa sổ chứa đường điện áp nạp."),
  (6, "Nối các mẫu bằng đường xanh, đánh dấu từng mẫu và bật lưới."),
  (7, "Ghi đơn vị giây và vôn trên hai trục."),
  (8, "Đặt tên đồ thị."),
  (9, "Giới hạn trục để thấy rõ quá trình tiến đến 10 V."),
  (10, "Lưu hình kết quả để đưa vào báo cáo."),
))

== Hình kết quả minh họa

#picture("lab1_bai2.png", [Dạng điện áp nạp từ 0 đến 50 s, bước lấy mẫu 1 s])

#pagebreak()
= Bài tập 3. Điện áp và dòng điện mạch R–L

== Trả lời câu hỏi – dữ kiện

Theo giáo trình (trang 4–5), các hàm cần vẽ là:
$ v(t)=10 cos(377t) "V", quad i(t)=5 cos(377t+pi/3) "A". $

Miền lấy mẫu là `t = 0:0.001:0.025`. Ý a vẽ đường nối các mẫu; ý b dùng dấu sao cho điện áp, vòng tròn cho dòng điện và ghi chú trong hình; ý c đặt hai hình trong một cửa sổ bằng `subplot`; ý d đặt hai hình trong hai cửa sổ bằng `figure`.

== Tính toán chung cho bốn ý

*Bước 1 — Lập vectơ thời gian.*
$ t_k=0.001k "s", quad k=0,1,...,25. $

Có 26 mẫu. Hai vectơ $v$ và $i$ được tính tại cùng các mốc $t_k$, vì vậy có cùng chiều dài với $t$.

*Bước 2 — Tính hai dạng sóng.* Tại mẫu đầu:
$ v(0)=10 cos(0)=10 "V", quad i(0)=5 cos(pi/3)=2.5 "A". $

Tại $t=0.001 "s"$, thay đúng thời gian vào hai biểu thức:
$ v(0.001)=10cos(0.377), quad i(0.001)=5cos(0.377+pi/3). $

Hàm `cos` dùng radian nên không đổi đối số sang độ. Giá trị `pi/3` là 60° nhưng được giữ dưới dạng radian trong mã.

*Bước 3 — Đọc quan hệ pha từ biểu thức.* Điện áp có pha ban đầu 0; dòng điện có pha ban đầu $+pi/3$, nên dòng điện sớm pha hơn điện áp 60° theo đúng hàm được đề cho. Mặc dù đề gọi đây là mạch R–L, báo cáo giữ nguyên dấu cộng của đề; không sửa thành dấu trừ. Nếu xét một mạch R–L thụ động nối tiếp theo quy ước thụ động thường dùng, dòng điện trễ pha; đó là điểm cần phân biệt với dữ kiện toán của bài này.

*Bước 4 — Chọn cách trình bày.* Hai đại lượng có đơn vị khác nhau nên trục tung ghi rõ cả V và A. Các nét nối trong ý a chỉ nối 26 mẫu; ý b biểu diễn chính các mẫu đó bằng ký hiệu rời rạc.

== Ý a. Hai đường trên một hệ trục

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai3a_rl_duong.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  t = 0:0.001:0.025;
  v = 10*cos(377*t);
  i = 5*cos(377*t+pi/3);
  figure(1);
  plot(t,v,'b-',t,i,'g-'); grid on;
  xlabel('Thời gian t (s)');
  ylabel('Điện áp (V), dòng điện (A)');
  title('Điện áp và dòng điện theo thời gian');
  legend('Điện áp v','Dòng điện i');
  axis([0 0.025 -10 10]);
  print(gcf,'lab1_bai3a.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc và đóng hình cũ."),
  (2, "Tạo 26 mẫu thời gian từ 0 đến 0,025 s, cách nhau 0,001 s."),
  (3, "Tính điện áp; đối số cos được tính bằng radian."),
  (4, "Tính dòng điện có pha ban đầu cộng π/3 radian."),
  (5, "Mở cửa sổ hình cho ý a."),
  (6, "Vẽ hai đường nối mẫu trên cùng hệ trục và bật lưới."),
  (7, "Ghi tên trục thời gian và đơn vị."),
  (8, "Ghi hai đại lượng và đơn vị; hai đường dùng chung trục tung."),
  (9, "Đặt tên đồ thị theo nội dung bài."),
  (10, "Phân biệt đường điện áp và dòng điện."),
  (11, "Giữ miền trục giống hình mẫu của giáo trình."),
  (12, "Lưu hình đường nối mẫu của ý a."),
))

== Hình kết quả minh họa

#picture(
  "lab1_bai3a.png",
  [Ý a: điện áp màu xanh dương và dòng điện màu xanh lá, vẽ bằng đường nối mẫu],
)

== Ý b. Điểm mẫu và ghi chú trong hình

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai3b_rl_diem.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  t = 0:0.001:0.025;
  v = 10*cos(377*t);
  i = 5*cos(377*t+pi/3);
  figure(1);
  plot(t,v,'b*',t,i,'go'); grid on;
  xlabel('Thời gian t (s)');
  ylabel('Điện áp (V), dòng điện (A)');
  title('Các mẫu điện áp và dòng điện');
  text(0.003,4,'Điện áp v');
  text(0.010,-1,'Dòng điện i');
  axis([0 0.025 -10 10]);
  print(gcf,'lab1_bai3b.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc và đóng hình cũ."),
  (2, "Tạo 26 mẫu thời gian từ 0 đến 0,025 s, cách nhau 0,001 s."),
  (3, "Tính điện áp; đối số cos được tính bằng radian."),
  (4, "Tính dòng điện có pha ban đầu cộng π/3 radian."),
  (5, "Mở cửa sổ hình cho ý b."),
  (6, "Vẽ điện áp bằng dấu sao và dòng điện bằng vòng tròn, không nối mẫu."),
  (7, "Ghi tên trục thời gian và đơn vị."),
  (8, "Ghi hai đại lượng dùng chung trục tung."),
  (9, "Đặt tên để phân biệt cách vẽ rời rạc."),
  (10, "Ghi chú đường điện áp tại vị trí gần hình mẫu."),
  (11, "Ghi chú đường dòng điện tại vị trí gần hình mẫu."),
  (12, "Giới hạn miền trục giống yêu cầu 3a."),
  (13, "Lưu hình các điểm mẫu của ý b."),
))

== Hình kết quả minh họa

#picture(
  "lab1_bai3b.png",
  [Ý b: dấu sao biểu diễn điện áp, vòng tròn biểu diễn dòng điện],
)

== Ý c. Hai hệ trục trong một cửa sổ

Lệnh `subplot(2,1,1)` chọn ô trên, còn `subplot(2,1,2)` chọn ô dưới. Cả hai ô đều nằm trong cửa sổ `figure(1)`; mỗi ô lặp lại đầy đủ dữ liệu của ý a hoặc ý b.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai3c_rl_subplot.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  t = 0:0.001:0.025;
  v = 10*cos(377*t);
  i = 5*cos(377*t+pi/3);
  figure(1);
  subplot(2,1,1);
  plot(t,v,'b-',t,i,'g-'); grid on;
  xlabel('Thời gian t (s)');
  ylabel('Điện áp (V), dòng điện (A)');
  title('Điện áp và dòng điện theo thời gian');
  legend('Điện áp v','Dòng điện i');
  axis([0 0.025 -10 10]);
  subplot(2,1,2);
  plot(t,v,'b*',t,i,'go'); grid on;
  xlabel('Thời gian t (s)');
  ylabel('Điện áp (V), dòng điện (A)');
  title('Các mẫu điện áp và dòng điện');
  text(0.003,4,'Điện áp v');
  text(0.010,-1,'Dòng điện i');
  axis([0 0.025 -10 10]);
  print(gcf,'lab1_bai3c.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc và đóng hình cũ."),
  (2, "Tạo 26 mẫu thời gian từ 0 đến 0,025 s, cách nhau 0,001 s."),
  (3, "Tính điện áp; đối số cos được tính bằng radian."),
  (4, "Tính dòng điện có pha ban đầu cộng π/3 radian."),
  (5, "Mở một cửa sổ chung."),
  (6, "Chọn ô trên để vẽ lại hình của ý a."),
  (7, "Vẽ hai đường nối mẫu trên cùng hệ trục và bật lưới."),
  (8, "Ghi tên trục thời gian và đơn vị."),
  (9, "Ghi hai đại lượng và đơn vị; hai đường dùng chung trục tung."),
  (10, "Đặt tên đồ thị theo nội dung bài."),
  (11, "Phân biệt đường điện áp và dòng điện."),
  (12, "Giữ miền trục giống hình mẫu của giáo trình."),
  (13, "Chọn ô dưới để vẽ lại hình của ý b."),
  (14, "Vẽ điện áp bằng dấu sao và dòng điện bằng vòng tròn, không nối mẫu."),
  (15, "Ghi tên trục thời gian và đơn vị."),
  (16, "Ghi hai đại lượng dùng chung trục tung."),
  (17, "Đặt tên để phân biệt cách vẽ rời rạc."),
  (18, "Ghi chú đường điện áp tại vị trí gần hình mẫu."),
  (19, "Ghi chú đường dòng điện tại vị trí gần hình mẫu."),
  (20, "Giới hạn miền trục giống yêu cầu 3a."),
  (21, "Lưu cả hai hệ trục trong một hình duy nhất."),
))

== Hình kết quả minh họa

#picture(
  "lab1_bai3c.png",
  [Ý c: một cửa sổ chứa cả hai cách biểu diễn bằng subplot],
)

== Ý d. Hai cửa sổ độc lập

Lệnh `figure(1)` chọn cửa sổ thứ nhất, `figure(2)` chọn cửa sổ thứ hai. Script của ý d tự tính dữ liệu, vì vậy có thể chạy mà không cần chạy ý a, b hoặc c trước.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai3d_rl_figure.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  t = 0:0.001:0.025;
  v = 10*cos(377*t);
  i = 5*cos(377*t+pi/3);
  figure(1);
  plot(t,v,'b-',t,i,'g-'); grid on;
  xlabel('Thời gian t (s)');
  ylabel('Điện áp (V), dòng điện (A)');
  title('Điện áp và dòng điện theo thời gian');
  legend('Điện áp v','Dòng điện i');
  axis([0 0.025 -10 10]);
  print(gcf,'lab1_bai3d_1.png','-dpng','-r180');
  figure(2);
  plot(t,v,'b*',t,i,'go'); grid on;
  xlabel('Thời gian t (s)');
  ylabel('Điện áp (V), dòng điện (A)');
  title('Các mẫu điện áp và dòng điện');
  text(0.003,4,'Điện áp v');
  text(0.010,-1,'Dòng điện i');
  axis([0 0.025 -10 10]);
  print(gcf,'lab1_bai3d_2.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc và đóng hình cũ."),
  (2, "Tạo 26 mẫu thời gian từ 0 đến 0,025 s, cách nhau 0,001 s."),
  (3, "Tính điện áp; đối số cos được tính bằng radian."),
  (4, "Tính dòng điện có pha ban đầu cộng π/3 radian."),
  (5, "Mở cửa sổ thứ nhất cho hình ý a."),
  (6, "Vẽ hai đường nối mẫu trên cùng hệ trục và bật lưới."),
  (7, "Ghi tên trục thời gian và đơn vị."),
  (8, "Ghi hai đại lượng và đơn vị; hai đường dùng chung trục tung."),
  (9, "Đặt tên đồ thị theo nội dung bài."),
  (10, "Phân biệt đường điện áp và dòng điện."),
  (11, "Giữ miền trục giống hình mẫu của giáo trình."),
  (12, "Lưu hình trong cửa sổ thứ nhất."),
  (13, "Mở cửa sổ thứ hai cho hình ý b."),
  (14, "Vẽ điện áp bằng dấu sao và dòng điện bằng vòng tròn, không nối mẫu."),
  (15, "Ghi tên trục thời gian và đơn vị."),
  (16, "Ghi hai đại lượng dùng chung trục tung."),
  (17, "Đặt tên để phân biệt cách vẽ rời rạc."),
  (18, "Ghi chú đường điện áp tại vị trí gần hình mẫu."),
  (19, "Ghi chú đường dòng điện tại vị trí gần hình mẫu."),
  (20, "Giới hạn miền trục giống yêu cầu 3a."),
  (21, "Lưu hình trong cửa sổ thứ hai."),
))

== Hình kết quả minh họa

#picture("lab1_bai3d_1.png", [Ý d: kết quả trong cửa sổ thứ nhất])

#block(breakable: false)[
  == Hình kết quả minh họa

  #picture("lab1_bai3d_2.png", [Ý d: kết quả trong cửa sổ thứ hai])

  == Kiểm tra kết quả

  Mỗi cách vẽ sử dụng 26 giá trị điện áp và 26 giá trị dòng điện. Các mẫu đầu bằng 10 V và 2,5 A; thay cách vẽ không làm thay đổi dữ liệu. Ý c tạo một cửa sổ với hai hệ trục; ý d tạo hai cửa sổ, mỗi cửa sổ có một hệ trục.
]

#pagebreak()
= Bài tập 4. Phân tích điện thế nút

== Trả lời câu hỏi – sơ đồ và dữ kiện

Tính điện thế $V_1,V_2,V_3$ so với nút đất của mạch trong giáo trình (trang 6). Hai nguồn dòng bơm lần lượt 5 A vào nút 1 và 2 A vào nút 3.

#picture("mach_nut.png", [Sơ đồ mạch điện thế nút, trích giáo trình (trang 6)])

== Lời giải từng bước

*Bước 1 — Viết phương trình Kirchhoff tại từng nút.* Chọn dòng qua các điện trở hướng ra nút đang xét. Khi đó:
$ (V_1-V_2)/10+(V_1-V_3)/20=5. $
$ (V_2-V_1)/10+V_2/50+(V_2-V_3)/40=0. $
$ (V_3-V_1)/20+(V_3-V_2)/40=2. $

*Bước 2 — Gom hệ số theo điện thế.* Hệ số đường chéo bằng tổng dẫn nối vào nút; hệ số ngoài đường chéo bằng âm dẫn giữa hai nút:
$
  mat(1/10+1/20, -1/10, -1/20; -1/10, 1/10+1/50+1/40, -1/40; -1/20, -1/40, 1/20+1/40) mat(V_1; V_2; V_3)=mat(5; 0; 2).
$

Ma trận bên trái có đơn vị S, vectơ điện thế có đơn vị V, nên tích có đơn vị A. Đặt ma trận tổng dẫn là $A$, vectơ nguồn là $J$, ta có $A V=J$; dùng `V = A\J` để giải, đúng gợi ý chia ma trận trong giáo trình.

*Bước 3 — Giải tay để đối chiếu.* Nhân phương trình nút 1 với 20, nút 2 với 200 và nút 3 với 40:
$ 3V_1-2V_2-V_3=100, quad -20V_1+29V_2-5V_3=0, quad -2V_1-V_2+3V_3=80. $

Cộng ba phương trình Kirchhoff ban đầu, các dòng giữa nút triệt tiêu. Toàn bộ 7 A từ hai nguồn đi qua điện trở 50 Ω:
$ V_2/50=5+2=7 arrow V_2=350 "V". $

Thế $V_2=350$ vào phương trình nút 1 sau khi nhân 20:
$ 3V_1-V_3=800 arrow V_3=3V_1-800. $

Thế vào phương trình nút 3 sau khi nhân 40:
$ -2V_1-350+3(3V_1-800)=80 arrow 7V_1=2830. $

Do đó:
$
  V_1=2830/7 approx 404.285714 "V", quad V_2=350 "V", quad V_3=2890/7 approx 412.857143 "V".
$

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai4_dien_the_nut.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  A = [1/10+1/20, -1/10, -1/20;
       -1/10, 1/10+1/50+1/40, -1/40;
       -1/20, -1/40, 1/20+1/40];
  J = [5;0;2];
  V = A\J;
  disp(V);
  sai_so = A*V-J;
  disp(sai_so);
  ```
]

#explanation((
  (1, "Chuẩn bị vùng làm việc."),
  (2, "Tạo hàng thứ nhất của ma trận tổng dẫn ứng với nút V1."),
  (3, "Tạo hàng thứ hai ứng với nút V2 và nhánh 50 Ω xuống đất."),
  (4, "Tạo hàng thứ ba ứng với nút V3; kết thúc ma trận."),
  (5, "Tạo vectơ dòng nguồn bơm vào ba nút theo đúng chiều hình vẽ."),
  (6, "Dùng phép chia trái để giải hệ A nhân V bằng J."),
  (7, "Hiển thị V1, V2, V3 theo thứ tự các hàng, đơn vị V."),
  (8, "Thế nghiệm vào hệ ban đầu và tính vectơ phần dư."),
  (9, "Hiển thị phần dư, chỉ còn sai số số học gần 0."),
))

== Kết quả và kiểm tra

#figure(
  data-table(
    table.header([*Nút*], [*Điện thế (V)*], [*Đối chiếu giáo trình*]),
    [1],
    [404,285714],
    [404,2857],
    [2],
    [350,000000],
    [350,0000],
    [3],
    [412,857143],
    [412,8571],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Điện thế ba nút so với nút đất],
)

Tại nút 1, $(V_1-V_2)/10=38/7 "A"$ và $(V_1-V_3)/20=-3/7 "A"$; tổng bằng 5 A. Tại nút 2, ba dòng là $-38/7$, $7$ và $-11/7$ A; tổng bằng 0. Tại nút 3, $3/7+11/7=2 "A"$. Cả ba phương trình đều được thỏa mãn và kết quả khớp số liệu trong giáo trình.

#pagebreak()
= Bài tập 5. Dòng điện qua điện trở cầu

== Trả lời câu hỏi – chiều quy ước

Tính dòng $I$ qua $R_B=5 "Ω"$ theo mũi tên từ trái sang phải trong giáo trình (trang 7). Nguồn áp 10 V có cực dương ở nút trên; ba dòng vòng lấy đúng chiều hình hướng dẫn.

#picture(
  "mach_cau.png",
  [Mạch cầu và chiều dòng cần tìm, trích giáo trình (trang 7)],
)

#picture(
  "dong_vong.png",
  [Chiều ba dòng vòng dùng để lập phương trình, trích giáo trình (trang 7)],
)

== Lời giải từng bước

*Bước 1 — Lập hệ phương trình vòng.* Dùng đúng các tổng điện trở và điện trở chung trong giáo trình:
$ 40I_1-10I_2-30I_3=10. $
$ -10I_1+30I_2-5I_3=0. $
$ -30I_1-5I_2+65I_3=0. $

*Bước 2 — Chuyển sang ma trận.*
$
  mat(40, -10, -30; -10, 30, -5; -30, -5, 65) mat(I_1; I_2; I_3)=mat(10; 0; 0).
$

*Bước 3 — Giải tay.* Từ phương trình thứ hai, chia cho 5 rồi chuyển vế:
$ -2I_1+6I_2-I_3=0 arrow I_3=6I_2-2I_1. $

Thế vào phương trình thứ ba sau khi chia 5:
$ -6I_1-I_2+13(6I_2-2I_1)=0 arrow 77I_2=32I_1. $

Suy ra $I_2=32I_1/77$ và $I_3=38I_1/77$. Thế vào phương trình thứ nhất:
$ (40-320/77-1140/77)I_1=10 arrow (1620/77)I_1=10. $

Các dòng vòng nhận được:
$
  I_1=77/162 approx 0.475309 "A", quad I_2=16/81 approx 0.197531 "A", quad I_3=19/81 approx 0.234568 "A".
$

*Bước 4 — Xác định dòng nhánh.* Trên $R_B$, dòng vòng $I_3$ hướng sang phải còn $I_2$ hướng sang trái. Vì vậy:
$ I=I_3-I_2=19/81-16/81=1/27 approx 0.037037 "A"=37.037037 "mA". $

Kết quả dương xác nhận dòng thực tế chạy từ trái sang phải theo mũi tên đề bài.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai5_dong_cau.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  A = [40,-10,-30; -10,30,-5; -30,-5,65];
  E = [10;0;0];
  Iv = A\E;
  I = Iv(3)-Iv(2);
  disp(Iv);
  disp(I);
  disp(A*Iv-E);
  ```
]

#explanation((
  (1, "Chuẩn bị vùng làm việc."),
  (2, "Nhập ma trận điện trở vòng theo ba phương trình của giáo trình."),
  (3, "Nhập vectơ nguồn áp: nguồn 10 V chỉ nằm trong vòng thứ nhất."),
  (4, "Giải hệ để nhận lần lượt I1, I2, I3."),
  (5, "Dòng qua RB hướng sang phải bằng I3 trừ I2."),
  (6, "Hiển thị ba dòng vòng, đơn vị A."),
  (7, "Hiển thị dòng nhánh qua RB, đơn vị A."),
  (8, "Kiểm tra phần dư của ba phương trình vòng."),
))

== Kết quả và kiểm tra

Điện thế tại đầu trái của $R_B$ bằng $V_a=10-10(I_1-I_2)=65/9 "V"$. Điện thế tại đầu phải bằng $V_b=10-15I_2=190/27 "V"$. Áp dụng Ohm cho riêng nhánh cầu:
$ (V_a-V_b)/5=(65/9-190/27)/5=1/27 "A". $

Kết quả này bằng đúng hiệu hai dòng vòng. Ba phần dư của hệ vòng chỉ còn sai số làm tròn của tính toán dấu phẩy động.

#pagebreak()
= Bài tập 6. Đáp ứng RC với một xung vuông

== Trả lời câu hỏi – dữ kiện

Theo giáo trình (trang 7–8), nguồn vào có mức cao 5 V, độ rộng nửa chu kỳ $T/2=0.5 "s"$ nên $T=1 "s"$. Tụ $C=10 "µF"$ có điện áp ban đầu bằng 0. Vẽ cùng một hình cho $R=2.5 "kΩ"$ và $R=10 "kΩ"$.

#picture("mach_rc.png", [Xung vào và mạch RC, trích giáo trình (trang 7)])

== Lời giải từng bước

*Bước 1 — Đổi đơn vị và tính hằng số thời gian.*
$ C=10 times 10^(-6) "F", quad tau=R C. $
$
  tau_1=2500 times 10 times 10^(-6)=0.025 "s", quad tau_2=10000 times 10 times 10^(-6)=0.1 "s".
$

*Bước 2 — Tính điện áp nạp trong nửa chu kỳ đầu.* Theo công thức giáo trình:
$ V_o(t)=5(1-e^(-t/tau)), quad 0 <= t <= 0.5 "s". $

Đặt $V_m=V_o(0.5)$ làm điện áp đầu của quá trình xả:
$ V_(m,1)=5(1-e^(-20)) approx 4.999999990 "V". $
$ V_(m,2)=5(1-e^(-5)) approx 4.966310265 "V". $

*Bước 3 — Tính điện áp xả trong nửa chu kỳ sau.*
$ V_o(t)=V_m e^(-(t-0.5)/tau), quad 0.5 < t <= 1 "s". $

Phải dùng $t-0.5$ trong số mũ vì quá trình xả bắt đầu tại 0,5 s. Dùng $t$ trực tiếp sẽ làm sai điều kiện đầu của giai đoạn xả.

*Bước 4 — Ghép hai miền thời gian.* Mã gán mẫu $t=0.5$ cho nhánh nạp. Nếu dùng biểu thức xả tại chính mốc đó thì $V_o(0.5)=V_m e^0=V_m$, nên hai biểu thức nối liên tục. Chọn bước 0,01 s vì đề không chỉ định bước cho bài này; có 101 mẫu trong chu kỳ đầu.

*Bước 5 — Tính các mốc đối chiếu.*
#figure(
  data-table(
    table.header([*Điện trở*], [*Điện áp tại 0,5 s*], [*Điện áp tại 1 s*]),
    [2,5 kΩ],
    [4,999999990 V],
    [$1.030577 times 10^(-8)$ V],
    [10 kΩ],
    [4,966310265 V],
    [0,033462735 V],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Điện áp cuối giai đoạn nạp và cuối chu kỳ đầu],
)

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai6_rc_xung.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  Vs = 5; C = 10e-6;
  T = 1; t = 0:0.01:T;
  R = [2500,10000];
  Vo = zeros(2,length(t));
  nap = (t <= T/2);
  xa = (t > T/2);
  for k = 1:2
      tau = R(k)*C;
      Vm = Vs*(1-exp(-(T/2)/tau));
      Vo(k,nap) = Vs*(1-exp(-t(nap)/tau));
      Vo(k,xa) = Vm*exp(-(t(xa)-T/2)/tau);
  end
  figure(1);
  plot(t,Vo(1,:),'b-*',t,Vo(2,:),'r-+');
  grid on;
  xlabel('Thời gian t (s)'); ylabel('Điện áp ra (V)');
  title('Đáp ứng RC trong chu kỳ đầu');
  legend('R = 2,5 kΩ','R = 10 kΩ');
  axis([0 1 0 5.5]);
  print(gcf,'lab1_bai6.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc và cửa sổ hình."),
  (2, "Gán biên độ nguồn 5 V và đổi 10 µF thành 10 nhân 10 mũ −6 F."),
  (3, "Chu kỳ là 1 s; chọn bước 0,01 s để thể hiện một chu kỳ."),
  (4, "Đổi hai giá trị điện trở từ kΩ sang Ω."),
  (5, "Cấp phát hai hàng điện áp, mỗi hàng ứng với một điện trở."),
  (6, "Đánh dấu các mẫu thuộc nửa chu kỳ nạp, gồm thời điểm chuyển."),
  (7, "Đánh dấu các mẫu thuộc nửa chu kỳ xả."),
  (8, "Lần lượt tính cho hai giá trị điện trở."),
  (9, "Tính hằng số thời gian của mạch đang xét."),
  (10, "Tính điện áp cuối giai đoạn nạp, dùng làm điện áp đầu giai đoạn xả."),
  (11, "Tính và gán các mẫu điện áp nạp vào hàng k."),
  (12, "Tính các mẫu xả với thời gian tính từ mốc T/2."),
  (13, "Kết thúc vòng lặp hai điện trở."),
  (14, "Mở một cửa sổ chứa cả hai đáp ứng."),
  (15, "Vẽ hai đáp ứng; dấu sao ứng với 2,5 kΩ và dấu cộng ứng với 10 kΩ."),
  (16, "Bật lưới để đọc các mốc thời gian."),
  (17, "Ghi tên và đơn vị cho hai trục."),
  (18, "Ghi rõ đang xét chu kỳ đầu với điện áp tụ ban đầu bằng 0."),
  (19, "Phân biệt hai giá trị điện trở."),
  (20, "Giới hạn trục thời gian trong một chu kỳ và trục áp quanh 5 V."),
  (21, "Lưu đồ thị điện áp ra của hai mạch RC."),
))

== Hình kết quả minh họa

#picture(
  "lab1_bai6.png",
  [Hai đáp ứng RC trong chu kỳ đầu: xanh dương ứng với 2,5 kΩ, đỏ ứng với 10 kΩ; điện áp tụ ban đầu bằng 0],
)

== Nhận xét và kiểm tra

Điện trở 2,5 kΩ cho hằng số thời gian nhỏ hơn nên tụ nạp và xả nhanh hơn. Điện trở 10 kΩ cho đáp ứng chậm hơn, chưa đạt chính xác 5 V ở cuối nửa chu kỳ nạp và còn khoảng 0,03346 V ở cuối chu kỳ đầu. Cả hai đường bắt đầu tại 0 V và liên tục ở thời điểm 0,5 s. Báo cáo chỉ xét chu kỳ đầu như hình hướng dẫn, vì công thức nạp cho điều kiện tụ ban đầu bằng 0 không thể lặp nguyên dạng ở mọi chu kỳ.

#pagebreak()
= Tổ chức mã và đối chiếu yêu cầu

Tệp `run_all.m` lần lượt chạy các script của Bài 1. Mỗi script tự khai báo dữ liệu và có thể chạy riêng. Các hình đã được lưu trước khi script tiếp theo đóng cửa sổ cũ. Khi cần xem tương tác hai cửa sổ của Bài tập 3d, chạy riêng `bai3d_rl_figure.m`.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `run_all.m`.

  #codly-offset(offset: 0)
  ```matlab
  bai1_ohm;
  bai2_tu_nap;
  bai3a_rl_duong;
  bai3b_rl_diem;
  bai3c_rl_subplot;
  bai3d_rl_figure;
  bai4_dien_the_nut;
  bai5_dong_cau;
  bai6_rc_xung;
  ```
]

#explanation((
  (1, "Chạy script của Bài tập 1."),
  (2, "Chạy script của Bài tập 2."),
  (3, "Chạy script của Bài tập 3, ý a."),
  (4, "Chạy script của Bài tập 3, ý b."),
  (5, "Chạy script của Bài tập 3, ý c."),
  (6, "Chạy script của Bài tập 3, ý d."),
  (7, "Chạy script của Bài tập 4."),
  (8, "Chạy script của Bài tập 5."),
  (9, "Chạy script của Bài tập 6."),
))

== Phạm vi hoàn thành

Đã thực hiện cả hai ý của Bài tập 1, đồ thị của Bài tập 2, đủ bốn cách vẽ ở Bài tập 3, điện thế ba nút ở Bài tập 4, dòng qua điện trở cầu ở Bài tập 5 và hai đáp ứng RC ở Bài tập 6. Các công thức và hình mạch dựa trên giáo trình (trang 4–8). ZIP Bài 1 chỉ chứa các tệp MATLAB của Bài 1; báo cáo PDF nộp riêng.

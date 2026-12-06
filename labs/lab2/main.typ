#import "../style.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(2, "HÀM TRONG MATLAB")

= Bài tập 1. Hàm điện trở nối tiếp

== Trả lời câu hỏi – dữ kiện

Theo _Giáo trình thực hành Phương pháp tính 2026_ (trang 20), viết hàm `equivRS(r)` tính điện trở tương đương của N điện trở nối tiếp; áp dụng cho:
$
  R_1=mat(10, 20, 15, 16, 5) "Ω", quad R_2=mat(80, 200, 400, 50, 250, 300) "Ω".
$

== Lời giải từng bước

*Bước 1 — Xác định đại lượng chung.* Các điện trở nối tiếp có cùng dòng điện $i$. Điện áp từng phần tử bằng $v_k=r_k i$ và điện áp toàn mạch bằng tổng điện áp phần tử:
$ v=sum_(k=1)^N v_k=i sum_(k=1)^N r_k. $

*Bước 2 — Suy ra điện trở tương đương.* So sánh với $v=R_("eq")i$:
$ R_("eq")=sum_(k=1)^N r_k. $

*Bước 3 — Tính bộ điện trở thứ nhất.*
$ R_("eq",1)=10+20+15+16+5=66 "Ω". $

*Bước 4 — Tính bộ điện trở thứ hai.*
$ R_("eq",2)=80+200+400+50+250+300=1280 "Ω". $

*Bước 5 — Đưa vào hàm.* `sum(r)` thực hiện đúng tổng các phần tử trong vectơ đầu vào. Hàm trả một giá trị; script giữ hai bộ dữ liệu và gọi cùng hàm hai lần.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `equivRS.m`.

  #codly-offset(offset: 0)
  ```matlab
  function req = equivRS(r)
      req = sum(r);
  end
  ```
]

#explanation((
  (
    1,
    "Khai báo hàm đúng tên tệp, nhận vectơ điện trở r và trả điện trở tương đương req.",
  ),
  (2, "Cộng các phần tử của vectơ r theo công thức mắc nối tiếp."),
  (3, "Kết thúc định nghĩa hàm; req tự động được trả về."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai1_noi_tiep.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  R1 = [10 20 15 16 5];
  R2 = [80 200 400 50 250 300];
  req1 = equivRS(R1);
  req2 = equivRS(R2);
  disp([req1;req2]);
  ```
]

#explanation((
  (1, "Chuẩn bị vùng làm việc."),
  (2, "Nhập bộ điện trở thứ nhất, đơn vị Ω."),
  (3, "Nhập bộ điện trở thứ hai, đơn vị Ω."),
  (4, "Gọi hàm nối tiếp cho bộ thứ nhất."),
  (5, "Gọi hàm nối tiếp cho bộ thứ hai."),
  (6, "Hiển thị hai kết quả theo thứ tự R1 rồi R2, đơn vị Ω."),
))

== Kết quả và kiểm tra

Kết quả in ra theo thứ tự hai bộ là 66 Ω và 1280 Ω. Điện trở tương đương lớn hơn mọi điện trở riêng của mỗi bộ. Kiểm tra thêm bộ chỉ có một điện trở cho kết quả bằng chính điện trở đó; chuyển vectơ hàng thành vectơ cột không làm thay đổi tổng.

#pagebreak()
= Bài tập 2. Hàm điện trở song song

== Trả lời câu hỏi – dữ kiện

Theo giáo trình (trang 20), tính điện trở tương đương khi hai bộ điện trở của Bài tập 1 lần lượt được mắc song song.

== Lời giải từng bước

*Bước 1 — Xác định đại lượng chung.* Các nhánh song song có cùng điện áp $v$. Dòng nhánh là $i_k=v/r_k$, còn dòng tổng bằng tổng dòng nhánh:
$ i=sum_(k=1)^N i_k=v sum_(k=1)^N 1/r_k. $

*Bước 2 — Suy ra điện trở tương đương.* So sánh với $i=v/R_("eq")$:
$ 1/R_("eq")=sum_(k=1)^N 1/r_k, quad R_("eq")=1/(sum_(k=1)^N 1/r_k). $

*Bước 3 — Tính bộ thứ nhất.* Quy đồng mẫu số 240:
$ 1/R_("eq",1)=1/10+1/20+1/15+1/16+1/5=(24+12+16+15+48)/240=23/48. $
$ R_("eq",1)=48/23 approx 2.086957 "Ω". $

*Bước 4 — Tính bộ thứ hai.* Quy đồng mẫu số 6000:
$ 1/R_("eq",2)=1/80+1/200+1/400+1/50+1/250+1/300. $
$ 1/R_("eq",2)=(75+30+15+120+24+20)/6000=71/1500. $
$ R_("eq",2)=1500/71 approx 21.126761 "Ω". $

*Bước 5 — Đưa vào hàm.* `1./r` là phép nghịch đảo từng phần tử; không dùng `1/r` vì đó là phép chia ma trận. Sau `sum`, kết quả là một số vô hướng nên phép `1/sum(...)` hợp lệ.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `equivRP.m`.

  #codly-offset(offset: 0)
  ```matlab
  function req = equivRP(r)
      req = 1/sum(1./r);
  end
  ```
]

#explanation((
  (1, "Khai báo hàm nhận vectơ các điện trở song song."),
  (
    2,
    "Lấy nghịch đảo từng điện trở bằng ./, cộng tổng dẫn rồi lấy nghịch đảo tổng.",
  ),
  (3, "Kết thúc hàm và trả điện trở tương đương."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai2_song_song.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  R1 = [10 20 15 16 5];
  R2 = [80 200 400 50 250 300];
  req1 = equivRP(R1);
  req2 = equivRP(R2);
  disp([req1;req2]);
  ```
]

#explanation((
  (1, "Chuẩn bị vùng làm việc."),
  (2, "Nhập bộ điện trở thứ nhất, đơn vị Ω."),
  (3, "Nhập bộ điện trở thứ hai, đơn vị Ω."),
  (4, "Gọi hàm song song cho bộ thứ nhất."),
  (5, "Gọi hàm song song cho bộ thứ hai."),
  (6, "Hiển thị hai kết quả theo thứ tự R1 rồi R2, đơn vị Ω."),
))

== Kết quả và kiểm tra

Với bộ thứ nhất, $2.086957<5 "Ω"$; với bộ thứ hai, $21.126761<50 "Ω"$. Cả hai điện trở tương đương đều nhỏ hơn điện trở nhỏ nhất trong bộ, phù hợp tính chất mắc song song. Bộ một phần tử cho kết quả bằng chính phần tử đó.

#pagebreak()
= Bài tập 3. Hàm tổng trở RLC nối tiếp

== Trả lời câu hỏi – dữ kiện

Theo giáo trình (trang 21), viết hàm tính biên độ và vẽ tổng trở với $R=100 "Ω"$, $L=4 "H"$, $C=1 "µF"$, tần số góc $omega$ từ 0 đến $pi$. Bài này không quy định bước tần số; chọn 0,01 rad/s để có đường lấy mẫu rõ ràng.

== Lời giải từng bước

*Bước 1 — Dùng đúng biểu thức của giáo trình.*
$ Z_("eq")=R+j omega L+1/(j omega C). $

*Bước 2 — Tách phần thực và phần ảo ở tần số dương.* Do $1/j=-j$:
$ Z_("eq")=R+j(omega L-1/(omega C)), quad omega>0. $

Đặt $X=omega L-1/(omega C)$ là phần phản kháng. Với số phức có phần thực R và phần ảo X, môđun được tính bằng:
$ abs(Z_("eq"))=sqrt(R^2+X^2)=sqrt(R^2+(omega L-1/(omega C))^2). $

Đây là phép tính môđun số phức tương ứng lệnh `abs` đã có trong giáo trình (trang 3), không thay thế công thức tổng trở của đề.

*Bước 3 — Đổi đơn vị và thay số.*
$ C=10^(-6) "F", quad Z_("eq")=100+j(4omega-10^6/omega) "Ω". $
$ abs(Z_("eq"))=sqrt(100^2+(4omega-10^6/omega)^2) "Ω", quad omega>0. $

*Bước 4 — Xử lý mẫu tại 0.* Biểu thức $1/(j omega C)$ không xác định khi $omega=0$. Khi $omega$ tiến về 0 từ phía dương, biên độ tăng không giới hạn vì nhánh tụ hở mạch trong mô hình lý tưởng. Mã ghi `Inf` vào phần tử đầu như một dấu hiệu cho giới hạn biên độ; đây không phải một tổng trở phức hữu hạn tại 0. Chỉ tính và vẽ các mẫu $omega>0$, tránh tạo `NaN` bởi phép chia phức cho 0.

*Bước 5 — Tính các mốc số và vẽ.* Vectơ `0:0.01:pi` kết thúc ở 3,14 rad/s vì π không phải bội nguyên của 0,01. Giá trị tại π dưới đây được tính riêng bằng công thức để kiểm tra biên liên tục, không thêm vào vectơ lấy mẫu.

#figure(
  data-table(
    table.header([*Tần số góc (rad/s)*], [*Phần ảo (Ω)*], [*Biên độ (Ω)*]),
    [0],
    [Không xác định],
    [Giới hạn vô hạn],
    [0,01],
    [−99 999 999,96],
    [99 999 999,960050],
    [1],
    [−999 996],
    [999 996,005000],
    [3,14],
    [−318 458,777580],
    [318 458,793280],
    [$pi$],
    [−318 297,319813],
    [318 297,335522],
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Các mốc đối chiếu của tổng trở RLC],
)

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `impedanceRLC.m`.

  #codly-offset(offset: 0)
  ```matlab
  function [Zeq,magZ,w] = impedanceRLC(R,L,C)
      w = 0:0.01:pi;
      Zeq = zeros(size(w));
      Zeq(1) = Inf;
      wp = w(2:end);
      Zeq(2:end) = R+1i*wp*L+1./(1i*wp*C);
      magZ = abs(Zeq);
      figure(1);
      plot(wp,magZ(2:end),'b-'); grid on;
      xlabel('Tần số góc ω (rad/s)');
      ylabel('Biên độ tổng trở (Ω)');
      title('Biên độ tổng trở mạch RLC nối tiếp');
  end
  ```
]

#explanation((
  (
    1,
    "Khai báo hàm nhận R, L, C theo đơn vị Ω, H, F; trả tổng trở, biên độ và vectơ tần số.",
  ),
  (2, "Lấy mẫu từ 0 với bước 0,01 rad/s; mẫu cuối bằng 3,14 rad/s."),
  (3, "Tạo vectơ tổng trở có kích thước giống vectơ tần số."),
  (
    4,
    "Ghi giá trị vô hạn tại tần số 0 để biểu diễn giới hạn biên độ của mô hình lý tưởng.",
  ),
  (5, "Chỉ lấy các tần số dương để tránh phép chia cho 0."),
  (
    6,
    "Tính tổng trở đúng công thức giáo trình; dùng 1i để không phụ thuộc biến i.",
  ),
  (7, "Lấy môđun của tổng trở phức tại từng tần số."),
  (8, "Mở cửa sổ hình tổng trở."),
  (9, "Vẽ các biên độ hữu hạn tại tần số dương; không vẽ điểm vô hạn."),
  (10, "Ghi rõ đang dùng tần số góc, không phải tần số tính bằng Hz."),
  (11, "Ghi đại lượng môđun tổng trở và đơn vị Ω."),
  (12, "Đặt tên đồ thị."),
  (13, "Kết thúc hàm và trả ba đầu ra."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai3_rlc.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  R = 100; L = 4; C = 1e-6;
  [Zeq,magZ,w] = impedanceRLC(R,L,C);
  disp([w(2),magZ(2);w(end),magZ(end)]);
  print(gcf,'lab2_bai3.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc."),
  (2, "Nhập đúng R = 100 Ω, L = 4 H và C = 1 µF."),
  (3, "Gọi hàm tính và vẽ tổng trở; nhận đủ ba đầu ra."),
  (4, "Hiển thị biên độ tại mẫu dương đầu và mẫu cuối để đối chiếu."),
  (5, "Lưu đồ thị được tạo bởi hàm tổng trở."),
))

== Hình kết quả minh họa

#picture(
  "lab2_bai3.png",
  [Biên độ tổng trở ở các mẫu tần số dương; mẫu tại 0 không được vẽ],
)

== Nhận xét và kiểm tra

Trên dải tần rất thấp của đề, phần $1/(omega C)$ lớn hơn nhiều so với $omega L$. Tổng trở có phần ảo âm và biên độ giảm khi tần số tăng. Điểm đầu dương cho biên độ xấp xỉ $10^8 "Ω"$ nên đồ thị tuyến tính có phần đầu rất cao; đó là hệ quả của dữ kiện, không phải lỗi vẽ. Các giá trị do `abs(Zeq)` trả về được đối chiếu với công thức căn bậc hai và trùng nhau trong sai số số học.

#pagebreak()
= Bài tập 4. Hàm độ lợi mạch lọc tích cực

== Trả lời câu hỏi – sơ đồ và dữ kiện

Theo giáo trình (trang 21), dùng $R=10 "kΩ"$, $C=100 "nF"$ và viết hàm `Gain(R,C)` vẽ $abs(V_("out")/V_("in"))$ với `w = 0:0.01:pi`. Mạch khuếch đại thuật toán được nối hồi tiếp theo cấu hình đệm điện áp.

#picture(
  "mach_loc.png",
  [Mạch RC kết hợp bộ đệm điện áp, trích giáo trình (trang 21)],
)

== Lời giải từng bước

*Bước 1 — Dùng quan hệ điện áp trong hướng dẫn.* Với bộ đệm lý tưởng, $V_("out")=V_+$. Điện áp tại ngõ vào không đảo là điện áp trên tụ của bộ chia áp RC:
$ V_("out")=Z_C/(R+Z_C) V_("in"), quad Z_C=1/(j omega C). $

*Bước 2 — Rút gọn tỷ số điện áp ở tần số dương.* Nhân tử và mẫu với $j omega C$:
$
  H(omega)=V_("out")/V_("in")=(1/(j omega C))/(R+1/(j omega C))=1/(1+j omega R C).
$

Biểu thức cuối có giá trị hữu hạn tại 0. Tại một chiều, tụ hở mạch, không có dòng qua R và bộ đệm cho $V_("out")=V_("in")$, nên $H(0)=1$. Dùng trực tiếp dạng cuối trong mã để không chia cho 0.

*Bước 3 — Lấy biên độ.*
$ G(omega)=abs(H(omega))=1/sqrt(1+(omega R C)^2). $

*Bước 4 — Đổi đơn vị và tính các mốc.*
$ R=10^4 "Ω", quad C=10^(-7) "F", quad R C=10^(-3) "s". $
$ G(omega)=1/sqrt(1+10^(-6)omega^2). $
$ G(0)=1, quad G(1) approx 0.999999500, quad G(3.14) approx 0.999995070. $

Tính riêng tại biên π để đối chiếu:
$ G(pi)=1/sqrt(1+10^(-6)pi^2) approx 0.999995065. $

*Bước 5 — Vẽ đúng dải tần.* Mã dùng đúng 315 mẫu từ 0 đến 3,14 rad/s. Đồ thị tự điều chỉnh trục tung quanh 1 để thấy mức thay đổi nhỏ, nhưng nhãn trục vẫn thể hiện biên độ tỷ số điện áp thực.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `Gain.m`.

  #codly-offset(offset: 0)
  ```matlab
  function Gain(R,C)
      w = 0:0.01:pi;
      H = 1./(1+1i*w*R*C);
      G = abs(H);
      figure(1);
      plot(w,G,'b-'); grid on;
      set(gca,'YTick',[0.999995 0.999997 0.999999 1]);
      set(gca,'YTickLabel',{'0,999995','0,999997','0,999999','1'});
      xlabel('Tần số góc ω (rad/s)');
      ylabel('Biên độ tỷ số điện áp');
      title('Đáp ứng biên độ mạch lọc tích cực');
  end
  ```
]

#explanation((
  (1, "Khai báo hàm vẽ đúng dạng không có đầu ra được đề yêu cầu."),
  (2, "Tạo đúng vectơ tần số góc của đề, gồm 315 mẫu."),
  (3, "Tính tỷ số điện áp phức từ biểu thức đã rút gọn trong giáo trình."),
  (4, "Tính biên độ tỷ số điện áp tại mỗi tần số."),
  (5, "Mở cửa sổ hình."),
  (6, "Vẽ biên độ theo tần số góc và bật lưới."),
  (7, "Đặt các mốc trục tung gần 1 để đọc mức thay đổi rất nhỏ."),
  (8, "Ghi đủ chữ số và dùng dấu phẩy thập phân ở nhãn trục tung."),
  (9, "Ghi tên trục tần số góc và đơn vị."),
  (10, "Ghi tên trục tung; tỷ số điện áp không có đơn vị."),
  (11, "Đặt tên đồ thị."),
  (12, "Kết thúc hàm sau khi tạo hình."),
))

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `bai4_loc_tich_cuc.m`.

  #codly-offset(offset: 0)
  ```matlab
  clear; clc; close all;
  R = 10e3; C = 100e-9;
  Gain(R,C);
  w = 0:0.01:pi;
  G = abs(1./(1+1i*w*R*C));
  disp([w(1),G(1);w(end),G(end)]);
  print(gcf,'lab2_bai4.png','-dpng','-r180');
  ```
]

#explanation((
  (1, "Chuẩn bị lại vùng làm việc."),
  (2, "Đổi 10 kΩ thành 10 mũ 4 Ω và 100 nF thành 10 mũ −7 F."),
  (3, "Gọi hàm vẽ đáp ứng đúng giao diện trong đề."),
  (4, "Tạo lại vectơ tần số để in các mốc kiểm tra."),
  (5, "Tính biên độ từ cùng công thức dùng trong hàm Gain."),
  (6, "Hiển thị biên độ tại tần số 0 và tại mẫu cuối."),
  (7, "Lưu hình đáp ứng biên độ."),
))

== Hình kết quả minh họa

#picture(
  "lab2_bai4.png",
  [Độ lợi biên độ trên dải tần đề cho, với trục tung phóng rõ biến thiên quanh 1],
)

== Nhận xét về điện áp ra khi tần số tăng

Với $omega>=0$, khi $omega$ tăng thì $(omega R C)^2$ tăng, mẫu số của $G$ tăng và $G$ giảm. Nếu giữ biên độ điện áp vào không đổi, biên độ điện áp ra giảm theo tần số. Ở tần số cao, tỷ số tiến về 0, nên đây là mạch lọc thông thấp có bộ đệm lý tưởng.

Trên riêng dải $0<=omega<=pi$ của đề, $omega R C<=0.003142$ nên độ lợi gần bằng 1. Từ 0 đến mẫu cuối 3,14 rad/s, mức giảm chỉ khoảng $1-0.999995070=0.000004930$, tức khoảng 0,000493%. Vì vậy hình thể hiện độ giảm rất nhỏ; không kết luận rằng điện áp ra giảm mạnh trên dải đang xét.

== Kiểm tra kết quả

Mẫu đầu có độ lợi đúng bằng 1; mọi mẫu còn lại có độ lợi dương và không vượt 1. Biên độ do `abs(1./(1+1i*w*R*C))` được đối chiếu với biểu thức căn bậc hai tại toàn bộ 315 mẫu. Hàm `Gain` chỉ tạo hình, đúng khai báo không có đầu ra mà đề yêu cầu.

#pagebreak()
= Tổ chức mã và đối chiếu yêu cầu

Các tệp `equivRS.m`, `equivRP.m`, `impedanceRLC.m` và `Gain.m` là các tệp hàm. Bốn script `bai1_noi_tiep.m`, `bai2_song_song.m`, `bai3_rlc.m`, `bai4_loc_tich_cuc.m` nhập dữ kiện và gọi các hàm tương ứng. Đặt các tệp của Bài 2 trong cùng thư mục làm việc của MATLAB rồi chạy script cần xem; có thể chạy `run_all_lab2.m` để chạy lần lượt cả bốn bài.

#block(breakable: false)[
  #set par(first-line-indent: 0pt)
  == Code bài làm – giải thích từng dòng

  Tệp `run_all_lab2.m`.

  #codly-offset(offset: 0)
  ```matlab
  bai1_noi_tiep;
  bai2_song_song;
  bai3_rlc;
  bai4_loc_tich_cuc;
  ```
]

#explanation((
  (1, "Chạy độc lập mã bài 1 trong danh sách của báo cáo."),
  (2, "Chạy độc lập mã bài 2 trong danh sách của báo cáo."),
  (3, "Chạy độc lập mã bài 3 trong danh sách của báo cáo."),
  (4, "Chạy độc lập mã bài 4 trong danh sách của báo cáo."),
))

== Phạm vi hoàn thành

Đã viết và áp dụng hai hàm điện trở cho đủ hai bộ dữ liệu; tính và vẽ biên độ tổng trở RLC; viết hàm độ lợi mạch lọc đúng giao diện và nhận xét điện áp ra. Các công thức dựa trên dữ kiện và hướng dẫn của giáo trình (trang 20–21), cùng định luật Ohm và quy tắc tính môđun số phức đã dùng trong giáo trình. ZIP Bài 2 chỉ chứa mã MATLAB của Bài 2; báo cáo PDF nộp riêng.

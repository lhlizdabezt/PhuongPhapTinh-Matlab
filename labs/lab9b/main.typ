#import "../style_lab5_8.typ": *
#show: report.with("9B", "MATLAB APP DESIGNER (TIẾP THEO)")

Các bài thực hành ở trang 64–66 của _Giáo trình thực hành Phương pháp tính 2026_ được triển khai thành ba thẻ trong cùng một ứng dụng MATLAB App Designer. Mỗi thẻ có bộ điều khiển và trục vẽ riêng. Khi mở ứng dụng, hàm khởi tạo vẽ sẵn kết quả theo bộ thông số minh họa.

= Bài tập 1. Tổng trở mạch RLC nối tiếp

== Lời giải

*Bước 1. Chuẩn hóa đơn vị.* Đọc điện trở $R$ theo $Omega$, điện cảm $L$ theo henry và điện dung $C_(mu "F")$ theo microfarad. Điện dung đưa vào biểu thức tổng trở là $C = 10^(-6) C_(mu "F")$ theo farad. Với $j^2=-1$, tổng trở của mạch nối tiếp tại $omega>0$ là

$
  Z(j omega) &= R + j omega L + 1 / (j omega C) \\
  &= R + j(omega L - 1/(omega C)).
$

*Bước 2. Tính môđun.* Phần thực là $R$ và phần ảo là $omega L - 1/(omega C)$. Vì vậy độ lớn cần biểu diễn là

$
  abs(Z(j omega)) = sqrt(R^2 + (omega L - 1/(omega C))^2).
$

*Bước 3. Chọn mẫu và xử lý gốc tọa độ.* Giữ miền trục hoành $[0,2 pi]$ theo đề. Chia miền này thành 360 khoảng đều, mỗi khoảng bằng $pi/180$ rad/s. Các điểm tính là $omega_k=k pi/180$ với $k=1,2,dots,360$. Tại $omega=0$, số hạng $1/(j omega C)$ không xác định. Khi $omega$ tiến đến 0 từ phía dương, $abs(Z(j omega))$ tăng vô hạn với $C>0$. Điểm gốc có mặt trên trục hoành, còn đường cong bắt đầu tại mẫu dương đầu tiên.

*Bước 4. Thay bộ thông số minh họa.* Với $R=100$ $Omega$, $L=4$ H và $C=1$ µF, tại $omega=pi$ rad/s, hai thành phần phản kháng theo thứ tự là

$
  omega L = 4 pi approx 12.566371 " Ω", quad
  1/(omega C) = 10^6/pi approx 318309.886184 " Ω".
$

Hiệu hai thành phần bằng khoảng $-318297.319813$ $Omega$. Kết hợp với điện trở $100$ $Omega$ cho $abs(Z(j pi)) approx 318297.335522$ $Omega$. Tính tương tự tại mẫu dương đầu tiên và tại đầu mút trên, thu được bảng sau.

#figure(
  bang(
    (
      [$omega$ (rad/s)],
      [$omega L - 1/(omega C)$ ($Omega$)],
      [$abs(Z)$ ($Omega$)],
    ),
    (
      ([$pi/180$], [−57 295 779.443269], [57 295 779.443356]),
      ([$pi$], [−318 297.319813], [318 297.335522]),
      ([$2 pi$], [−159 129.810351], [159 129.841772]),
    ),
    columns: (1.35fr, 2fr, 2fr),
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Giá trị tổng trở tại ba tần số góc trong bộ thông số minh họa.],
)

== Mã MATLAB và thao tác

Ba ô số nhận $R$, $L$, $C$. Nút *Vẽ tổng trở* gọi `RlcPushed`, lấy giá trị từ giao diện rồi gọi `TongTro9B`. Lệnh `plot` nhận `abs(z)` làm tung độ. Dòng dưới biểu đồ hiện giá trị ở $2 pi$ rad/s và ghi rõ ý nghĩa của điểm $omega=0$.

#include "ma_rlc.typ"

== Kết quả minh họa

#hinh(
  image("assets/lab9b_rlc.png", width: 100%),
  [Thẻ mạch RLC với $R=100$ $Omega$, $L=4$ H và $C=1$ µF.],
) <rlc-9b>

Ở @rlc-9b, độ lớn tổng trở tại mẫu đầu vào cỡ $5.73 times 10^7$ $Omega$ nên đường cong giảm rất nhanh ở phía trái của trục tuyến tính. Với bộ thông số này, $omega L$ nhỏ hơn $1/(omega C)$ trên toàn bộ miền đang vẽ.

= Bài tập 2. Đặc tuyến MOSFET kênh N

== Lời giải

*Bước 1. Lập miền và tham số.* Lấy $V_"DS" = 0, 0.1, dots, 5$ V, gồm 51 điểm. Bốn điện áp cổng–nguồn $V_"GS"$ lần lượt là $0.5$, $2$, $3.5$ và $4.5$ V. Từ năm ô nhập trong giao diện, đặt

$
  K=mu_n C_"ox" W/L, quad u=V_"GS"-V_T.
$

Chiều rộng $W$ và chiều dài $L$ cùng đơn vị micromet nên $W/L$ không có đơn vị. Khi $mu_n C_"ox"$ tính theo µA/V², dòng $I_"DS"$ tính theo µA. Hệ số $lambda$ tính theo V⁻¹ làm cho $1+lambda V_"DS"$ không có đơn vị.

*Bước 2. Áp dụng đúng ba miền của đề.* Xét điều kiện ngưng dẫn trước. Với $u>0$, so sánh từng mẫu $V_"DS"$ với $u$ và tính theo biểu thức tương ứng.

$
  I_"DS" = cases(
    0 & quad u <= 0,
    K (u V_"DS" - V_"DS"^2/2)(1+lambda V_"DS") & quad u>0 " và " V_"DS"<=u,
    K u^2 (1+lambda V_"DS") & quad u>0 " và " V_"DS">u.
  )
$

Biểu thức bão hòa được giữ theo trang 64 của giáo trình. Tại $V_"DS"=u>0$ mẫu vẫn nằm ở miền tuyến tính, cho dòng $K u^2(1+lambda u)/2$. Giới hạn phía bão hòa khi $V_"DS"$ tiến đến $u$ bằng $K u^2(1+lambda u)$. Vì thế, công thức đề cho tạo ra bước nhảy tại điểm đổi miền. Đường vẽ ngắt giữa mẫu cuối của miền tuyến tính và mẫu đầu của miền bão hòa để thể hiện hệ quả này đúng với dữ liệu rời rạc.

*Bước 3. Thay bộ thông số minh họa.* Chọn $mu_n C_"ox"=200$ µA/V², $V_T=0.7$ V, $lambda=0.02$ V⁻¹, $W=180$ µm và $L=90$ µm. Khi đó

$
  K=200 times (180/90)=400 " µA/V²", quad
  u in {-0.2, 1.3, 2.8, 3.8} " V".
$

Với $V_"GS"=0.5$ V, $u=-0.2$ V nên cả đường có dòng bằng 0. Với $V_"GS"=2$ V, $u=1.3$ V. Tại $V_"DS"=1.3$ V, sử dụng công thức tuyến tính.

$
  I_"DS" = 400(1.3 times 1.3 - 1.3^2/2)(1 + 0.02 times 1.3)
  = 346.788 " µA".
$

Mẫu kế tiếp $V_"DS"=1.4$ V thuộc miền bão hòa và có dòng $400 times 1.3^2 times (1+0.02 times 1.4)=694.928$ µA. Các mẫu trước và sau ngưỡng của hai đường còn lại tính theo cùng quy tắc.

#figure(
  bang(
    ([$V_"DS"$ (V)], [$0.5$ V], [$2.0$ V], [$3.5$ V], [$4.5$ V]),
    (
      ([0.0], [0.000], [0.000], [0.000], [0.000]),
      ([1.3], [0.000], [346.788], [1147.068], [1680.588]),
      ([1.4], [0.000], [694.928], [1208.928], [1784.608]),
      ([2.8], [0.000], [713.856], [1655.808], [2838.528]),
      ([2.9], [0.000], [715.208], [3317.888], [2884.108]),
      ([3.8], [0.000], [727.376], [3374.336], [3107.488]),
      ([3.9], [0.000], [728.728], [3380.608], [6226.528]),
      ([5.0], [0.000], [743.600], [3449.600], [6353.600]),
    ),
    columns: (1.1fr, 1fr, 1fr, 1fr, 1fr),
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Dòng $I_"DS"$ theo µA. Bốn cột bên phải tương ứng bốn giá trị $V_"GS"$.],
)

== Mã MATLAB và thao tác

Năm ô số nhận $mu_n C_"ox"$, $V_T$, $lambda$, $W$ và $L$. Nút *Vẽ đặc tuyến* gọi `MosPushed`. Hàm `DongMOSFET9B` tính ma trận dòng điện có mỗi hàng ứng với một $V_"GS"$ và mỗi cột ứng với một $V_"DS"$. Khi so sánh một mẫu với ranh giới, ứng dụng dùng dung sai nhỏ cỡ sai số làm tròn của số dấu phẩy động để giữ quy ước $V_"DS"=u$ thuộc miền tuyến tính. Mỗi đường được ngắt bằng `NaN` nếu có hai miền.

#include "ma_mos.typ"

== Kết quả minh họa

#hinh(
  image("assets/lab9b_mosfet.png", width: 100%),
  [Bốn đặc tuyến MOSFET kênh N trên cùng trục, tính theo biểu thức của giáo trình.],
) <mos-9b>

@mos-9b thể hiện đường ngưng dẫn nằm ở $I_"DS"=0$ và ba vị trí đổi miền tại $V_"DS"=1.3$, $2.8$ và $3.8$ V. Các dấu chấm là mẫu tính với bước $0.1$ V.

= Bài tập 3. Máy tạo dạng sóng

== Lời giải

*Bước 1. Bố trí điều khiển.* Núm rời rạc chọn Sin, Tam giác, Vuông hoặc Răng cưa. Ba núm liên tục đặt biên độ $A$ trong khoảng $[0,5]$ V, số chỉ tần số trong khoảng $[0,100]$ và thời gian vẽ $t_"vẽ"$ trong khoảng $[0,10]$ s. Công tắc chọn Hz hoặc kHz. Nếu chọn kHz, nhân số chỉ tần số với $1000$ để nhận tần số $f$ theo Hz.

*Bước 2. Tạo mẫu và tính dạng sóng.* Với thời gian $t$ tính theo giây, đối số đưa vào hàm MATLAB là $phi = 2 pi f t$. Các hàm của đề được dùng trực tiếp cho bốn trường hợp dưới đây.

#figure(
  bang(
    ([Dạng], [Biểu thức cho mẫu $y(t)$], [Hàm MATLAB]),
    (
      ([Sin], [$A sin(phi)$], [`sin(phi)`]),
      ([Tam giác], [$A dot op("sawtooth")(phi,0.5)$], [`sawtooth(phi,0.5)`]),
      ([Vuông], [$A dot op("square")(phi)$], [`square(phi)`]),
      ([Răng cưa], [$A dot op("sawtooth")(phi)$], [`sawtooth(phi)`]),
    ),
    columns: (1.02fr, 1.7fr, 1.45fr),
  ),
  kind: table,
  supplement: [Bảng],
  caption: [Hàm tạo mẫu cho bốn dạng sóng theo tần số và biên độ.],
)

Tham số $0.5$ đặt đỉnh của hàm tam giác ở giữa chu kỳ. Hàm `square` dùng hệ số lấp đầy mặc định $50$%. Với $f>0$, chu kỳ theo thời gian là $T=1/f$. Trường hợp $f=0$ giữ pha bằng 0 trong toàn bộ khoảng vẽ. Trường hợp thời gian vẽ bằng 0 chỉ có một mẫu tại $t=0$.

Ứng dụng lấy mẫu đều với tốc độ mục tiêu ít nhất $200$ mẫu mỗi giây và ít nhất 48 khoảng mẫu mỗi chu kỳ. Trên đoạn cần xem $[0,t_"cuối"]$ có độ dài dương, số khoảng $N$ lấy bằng giá trị nguyên trên của $max(200, 48 f)t_"cuối"$. Vectơ MATLAB bằng `linspace(0,tCuoi,n+1)`, gồm cả hai đầu mút.

*Bước 3. Kiểm tra theo thông số minh họa.* Với $f=4$ Hz, $A=2$ V và $t_"vẽ"=1$ s, chu kỳ bằng $0.25$ s nên bốn dạng sóng đều có bốn chu kỳ trên trục. Tín hiệu sin tại $t=0$ bằng 0 và đạt $2$ V ở một phần tư chu kỳ. Dạng tam giác đi từ $-2$ V đến $2$ V trong nửa chu kỳ đầu rồi trở về $-2$ V. Dạng vuông nhận đúng hai mức $-2$ V và $2$ V. Dạng răng cưa tăng đều trong từng chu kỳ và quay về $-2$ V ở đầu chu kỳ kế tiếp.

== Mã MATLAB và thao tác

Các thuộc tính `ValueChangedFcn` của bốn núm và công tắc đều gọi `SongChanged`. Hàm `VeDangSong9B` đọc các thông số hiện tại, đổi tần số sang Hz, gọi `DangSong9B` để tính mẫu và cập nhật trục. Các hàm tạo sóng vuông và răng cưa thuộc Signal Processing Toolbox.

Ứng dụng vẽ toàn bộ mẫu trên khoảng được chọn khi $f t_"vẽ" <= 200$. Với số chu kỳ lớn hơn 200, trục trên giữ toàn bộ khoảng thời gian và biểu diễn giới hạn $[-A,A]$. Trục dưới hiển thị các mẫu thực của tám chu kỳ đầu. Cách hiển thị này thích hợp khi một khoảng quan sát dài chứa quá nhiều chu kỳ để phân biệt trên một trục.

#include "ma_song.typ"

== Kết quả minh họa

#hinh(
  image("assets/lab9b_sin.png", width: 100%),
  [Tín hiệu sin với $f=4$ Hz, $A=2$ V và thời gian vẽ $1$ s.],
)

#hinh(
  image("assets/lab9b_triangle.png", width: 100%),
  [Tín hiệu tam giác có đỉnh ở giữa mỗi chu kỳ, cùng bộ thông số minh họa.],
)

#hinh(
  image("assets/lab9b_square.png", width: 100%),
  [Tín hiệu vuông có hai mức đối xứng quanh $0$ V, cùng bộ thông số minh họa.],
)

#hinh(
  image("assets/lab9b_ramp.png", width: 100%),
  [Tín hiệu răng cưa tăng đều giữa hai lần trở về mức thấp.],
)

#hinh(
  image("assets/lab9b_detail.png", width: 100%),
  [Khi chọn $100$ kHz và $10$ s, ứng dụng vẽ giới hạn biên độ trên toàn khoảng và phóng tám chu kỳ đầu trên trục dưới.],
)

== Mở và kiểm tra ứng dụng

Sau khi giải nén, mở `ThucHanhAppDesigner9B.mlapp` bằng App Designer, giữ bốn hàm MATLAB đi cùng trong Current Folder rồi chọn *Run*. Các ô số của thẻ RLC và MOSFET có nút vẽ riêng. Thẻ máy tạo dạng sóng cập nhật khi người dùng đổi giá trị trên một điều khiển.

Trong MATLAB R2025b, ứng dụng được kiểm tra bằng cách đổi bộ thông số RLC, đối chiếu điểm đổi miền của đặc tuyến MOSFET, lần lượt chọn cả bốn dạng sóng, chuyển Hz sang kHz và thử biên độ hoặc thời gian bằng 0. Ở cấu hình $100$ kHz và $10$ s, trục chính giữ miền $[0,10]$ s, còn tám chu kỳ đầu kéo dài $8/10^5=80$ µs.

#pagebreak(weak: true)
= Phụ lục. Mã lớp ứng dụng MATLAB App Designer

Danh sách dưới đây chép nguyên mã lớp từ ứng dụng. Các dòng khai báo đối tượng và dựng giao diện tương ứng với phần bố trí trong Design View. Các dòng xử lý sự kiện đọc điều khiển, gọi hàm tính toán và cập nhật đồ thị. Cột số dòng dùng cùng thứ tự với mã của lớp.
#include "ma_giao_dien.typ"

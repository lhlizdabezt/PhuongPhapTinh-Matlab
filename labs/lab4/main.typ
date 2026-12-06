#import "../style.typ": *
#import "@preview/codly:1.3.0": codly-offset
#show: report.with(4, "GIẢI HỆ PHƯƠNG TRÌNH TUYẾN TÍNH")

= Bài tập 1. Phương pháp Gauss

== Trả lời câu hỏi – yêu cầu ý c và ý d

Theo _Giáo trình thực hành Phương pháp tính 2026_ (trang 31), ý c yêu cầu hoàn thành hàm `x = Gauss(A,b)` từ thuật toán ở phần lý thuyết; ý d áp dụng hàm đó cho Bài tập 4 của Lab 1. Báo cáo giữ ký hiệu c–d đúng như đề, không thêm các ý khác.

== Ý c. Công thức và thuật toán

*Bước 1 — Viết hệ ở dạng ma trận.* Với $n$ phương trình, $A$ là ma trận hệ số, $b$ là vectơ vế phải và $x$ là vectơ ẩn:

$ A x=b, quad sum_(j=1)^n a_(i j)x_j=b_i, quad i=1,...,n. $

Mã dùng ma trận số thực kiểu `double`, $A$ vuông và vế phải có $n$ phần tử. Các bài đang xét có phần tử trụ khác 0. Thuật toán theo giáo trình không đổi hàng; nếu một phần tử trụ bằng 0 thì báo lỗi, không suy ra ngay rằng hệ vô nghiệm.

*Bước 2 — Khử thuận.* Với cột trụ $k$ và mỗi hàng $i>k$, tính:

$ lambda_(i k)=a_(i k)/a_(k k). $

Thực hiện cùng một phép biến đổi trên cả hệ số và vế phải:

$ a_(i j) arrow.l a_(i j)-lambda_(i k)a_(k j), quad j=k+1,...,n, $
$ b_i arrow.l b_i-lambda_(i k)b_k, quad a_(i k) arrow.l 0. $

Sau khi khử các cột $k=1,...,n-1$, hệ trở thành $T x=b'$ với $T$ tam giác trên. Không sửa vế phải theo một phép biến đổi khác với ma trận hệ số.

*Bước 3 — Thế ngược.* Công thức ở trang 28–29 được viết tổng quát:

$ x_n=b'_n/t_(n n), $
$ x_k=(b'_k-sum_(j=k+1)^n t_(k j)x_j)/t_(k k), quad k=n-1,...,1. $

== Code bài làm – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `Gauss.m`, dòng 1–14.
    #codly-offset(offset: 0)
    ```matlab
    function x = Gauss(A,b)
    [n,m] = size(A);
    if n == 0 || n ~= m || numel(b) ~= n
        error('Kích thước A và b không phù hợp.');
    end
    b = b(:);
    for k = 1:n-1
        if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
        for i = k+1:n
            lambda = A(i,k)/A(k,k);
            for j = k+1:n
                A(i,j) = A(i,j)-lambda*A(k,j);
            end
            b(i) = b(i)-lambda*b(k);
    ```
  ]

  #explanation((
    (1, "Khai báo đúng giao diện Gauss(A,b), trả về vectơ nghiệm x."),
    (2, "Lấy số hàng n và số cột m của ma trận hệ số."),
    (3, "Kiểm tra ma trận vuông, không rỗng và số phần tử vế phải."),
    (4, "Báo lỗi nếu kích thước dữ liệu không phù hợp."),
    (5, "Kết thúc khâu kiểm tra kích thước."),
    (6, "Đưa vế phải về vectơ cột để cập nhật từng phần tử."),
    (7, "Lần lượt chọn cột trụ từ 1 đến n−1."),
    (8, "Dừng bằng thông báo lỗi khi phần tử trụ bằng 0."),
    (9, "Xét từng hàng nằm dưới hàng trụ."),
    (10, "Tính hệ số khử từ phần tử cần triệt tiêu và phần tử trụ."),
    (11, "Duyệt các cột nằm bên phải cột đang khử."),
    (12, "Trừ bội của hàng trụ khỏi hàng đang xét."),
    (13, "Kết thúc cập nhật các hệ số của hàng."),
    (14, "Cập nhật vế phải bằng cùng phép biến đổi hàng."),
  ))

]

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `Gauss.m`, dòng 15–27.
    #codly-offset(offset: 14)
    ```matlab
            A(i,k) = 0;
        end
    end
    x = zeros(n,1);
    for k = n:-1:1
        if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
        tong = b(k);
        for j = k+1:n
            tong = tong-A(k,j)*x(j);
        end
        x(k) = tong/A(k,k);
    end
    end
    ```
  ]

  #explanation((
    (15, "Gán phần tử dưới trụ bằng 0 sau khi khử."),
    (16, "Kết thúc khử đối với một hàng bên dưới."),
    (17, "Kết thúc quá trình khử thuận."),
    (18, "Khởi tạo vectơ cột chứa n nghiệm."),
    (19, "Thế ngược từ hàng cuối lên hàng đầu."),
    (20, "Kiểm tra đường chéo trước phép chia khi thế ngược."),
    (21, "Bắt đầu tử số bằng vế phải của hàng k."),
    (22, "Duyệt các nghiệm đã tìm ở các hàng bên dưới."),
    (23, "Trừ đóng góp của nghiệm đã biết khỏi tử số."),
    (24, "Kết thúc tính tử số của phương trình hàng k."),
    (25, "Chia cho phần tử đường chéo để tìm nghiệm x(k)."),
    (26, "Kết thúc vòng lặp thế ngược."),
    (27, "Kết thúc định nghĩa hàm Gauss."),
  ))

]

Các nghiệm bên dưới phải được tính trước khi tìm $x_k$. Biến `tong` giữ tử số; không đặt tên biến là `sum` để tránh che hàm MATLAB cùng tên.

#pagebreak()
== Ý d. Áp dụng cho mạch điện thế nút của Lab 1

Mạch ở trang 6 gồm các điện trở 10 Ω, 20 Ω, 40 Ω và điện trở 50 Ω xuống đất; hai nguồn dòng bơm 5 A và 2 A vào các nút 1 và 3. Điện thế $V_1,V_2,V_3$ được đo so với nút đất.

#picture(
  "mach_nut.png",
  [Mạch điện thế nút dùng cho ý d, trích giáo trình (trang 6)],
)

*Bước 1 — Lập phương trình nút.* Chọn các dòng qua điện trở hướng ra khỏi nút như hướng dẫn của giáo trình:

$ (V_1-V_2)/10+(V_1-V_3)/20=5, $
$ (V_2-V_1)/10+V_2/50+(V_2-V_3)/40=0, $
$ (V_3-V_1)/20+(V_3-V_2)/40=2. $

Tổng dẫn có đơn vị S, điện thế có đơn vị V và vế phải có đơn vị A. Dạng ma trận là:

$ A=mat(3/20, -1/10, -1/20; -1/10, 29/200, -1/40; -1/20, -1/40, 3/40), $
$ b=vec(5, 0, 2), quad V=vec(V_1, V_2, V_3), quad A V=b. $

*Bước 2 — Viết hệ tương đương để trình bày khử thuận.* Nhân cả ba phương trình với 200 để các hệ số ban đầu là số nguyên:

$ M=200A=mat(30, -20, -10; -20, 29, -5; -10, -5, 15), $
$ c=200b=vec(1000, 0, 400), quad M V=c. $

Phép nhân này không đổi nghiệm và không đổi các tỉ số khử. Mã MATLAB vẫn nhập trực tiếp ma trận tổng dẫn $A$ và nguồn dòng $b$; ma trận $M$ chỉ dùng để trình bày phép tính tay dễ theo dõi.

*Bước 3 — Khử cột thứ nhất.*

$ lambda_(21)=(-20)/30=-2/3, quad lambda_(31)=(-10)/30=-1/3. $

Thay hàng 2 bằng hàng 2 cộng $2/3$ hàng 1, hàng 3 bằng hàng 3 cộng $1/3$ hàng 1. Các phần tử mới được tính:

$ m'_(22)=29-(2/3)20=47/3, quad m'_(23)=-5-(2/3)10=-35/3, $
$ m'_(32)=-5-(1/3)20=-35/3, quad m'_(33)=15-(1/3)10=35/3. $

Vế phải đồng thời trở thành $c'_2=2000/3$ và $c'_3=400+1000/3=2200/3$. Do đó:

$ M^((1))=mat(30, -20, -10; 0, 47/3, -35/3; 0, -35/3, 35/3), $
$ c^((1))=vec(1000, 2000/3, 2200/3). $

*Bước 4 — Khử cột thứ hai.*

$ lambda_(32)=(-35/3)/(47/3)=-35/47. $

Thay hàng 3 bằng hàng 3 cộng $35/47$ hàng 2:

$ m''_(33)=35/3-(35/47)(35/3)=140/47, $
$ c''_3=2200/3+(35/47)(2000/3)=57800/47. $

Hệ tam giác trên cuối cùng là:

$ T=mat(30, -20, -10; 0, 47/3, -35/3; 0, 0, 140/47), $
$ c^((2))=vec(1000, 2000/3, 57800/47), quad T V=c^((2)). $

*Bước 5 — Thế ngược từ hàng cuối.*

$ V_3=(57800/47)/(140/47)=2890/7 approx 412","857142857 "V". $
$ V_2=((2000/3)+(35/3)V_3)/(47/3)=(2000+35V_3)/47=350 "V". $
$ V_1=(1000+20V_2+10V_3)/30=2830/7 approx 404","285714286 "V". $

Kết quả là:

$ V=vec(2830/7, 350, 2890/7) "V". $

*Bước 6 — Thay nghiệm vào các phương trình gốc.*

$ (V_1-V_2)/10+(V_1-V_3)/20=38/7-3/7=5 "A", $
$ (V_2-V_1)/10+V_2/50+(V_2-V_3)/40=-38/7+7-11/7=0 "A", $
$ (V_3-V_1)/20+(V_3-V_2)/40=3/7+11/7=2 "A". $

Cả ba phương trình đều được thỏa mãn chính xác bởi các phân số trên. Kết quả làm tròn bốn chữ số thập phân trùng số liệu giáo trình: 404,2857 V; 350,0000 V; 412,8571 V.

== Code áp dụng Gauss – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `bai1_gauss.m`, dòng 1–12.
    #codly-offset(offset: 0)
    ```matlab
    clear; clc; close all;
    format long g;
    A = [1/10+1/20, -1/10, -1/20;
         -1/10, 1/10+1/50+1/40, -1/40;
         -1/20, -1/40, 1/20+1/40];
    b = [5;0;2];
    V = Gauss(A,b);
    phan_du = A*V-b;
    doi_chieu = A\b;
    disp('Điện thế V1, V2, V3 (V):'); disp(V);
    disp('Phần dư A*V-b (A):'); disp(phan_du);
    fprintf('Sai lệch với phép chia trái: %.3e\n',max(abs(V-doi_chieu)));
    ```
  ]

  #explanation((
    (1, "Xóa biến, làm sạch cửa sổ lệnh và đóng hình cũ."),
    (2, "Chọn cách hiển thị số với độ chính xác dài."),
    (3, "Nhập hàng 1 của ma trận tổng dẫn theo phương trình nút 1."),
    (4, "Nhập hàng 2 theo các điện trở nối với nút 2."),
    (5, "Nhập hàng 3 theo các điện trở nối với nút 3."),
    (6, "Nhập nguồn dòng bơm vào ba nút, đơn vị A."),
    (7, "Gọi hàm Gauss tự viết để tìm điện thế ba nút."),
    (8, "Tính phần dư bằng dữ kiện gốc, đơn vị A."),
    (9, "Giải bằng phép chia trái chỉ để đối chiếu kết quả Gauss."),
    (10, "In tên đại lượng và vectơ điện thế, đơn vị V."),
    (11, "In vectơ phần dư của ba phương trình dòng điện."),
    (12, "In sai lệch lớn nhất giữa Gauss và kết quả đối chiếu."),
  ))

]

== Kết quả MATLAB và đối chiếu

#figure(
  table(
    columns: (0.8fr, 1.4fr, 1fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Đại lượng*], [*Kết quả MATLAB (V)*], [*Giá trị chính xác*]),
    [$V_1$], [404,285714286], [$2830/7$],
    [$V_2$], [350,000000000], [$350$],
    [$V_3$], [412,857142857], [$2890/7$],
  ),
  caption: [Điện thế ba nút tính bằng hàm Gauss],
  supplement: [Bảng],
)

#figure(
  table(
    columns: (1fr, 1.5fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương trình*], [*Phần dư (A)*]),
    [Nút 1], [$3","552714 times 10^(-15)$],
    [Nút 2], [$-1","776357 times 10^(-15)$],
    [Nút 3], [0],
  ),
  caption: [Phần dư tính từ ma trận tổng dẫn và nguồn dòng gốc],
  supplement: [Bảng],
)

Phần dư được tính bằng $r=A V-b$ trên dữ kiện ban đầu. Giá trị lớn nhất khoảng $3","553 times 10^(-15)$ A là sai khác ở mức làm tròn số thực. Phần dư nhỏ không được gọi là sai số thật của nghiệm; ở đây nghiệm còn được kiểm tra độc lập bằng phân số chính xác và phép chia trái `A\b`.

#pagebreak()
= Bài tập 2. Phương pháp phân tích LU

== Trả lời câu hỏi – yêu cầu ý a và ý b

Ý a yêu cầu giải hệ bằng mã LU ở phần lý thuyết và viết một thuật toán khác để tách LU, rồi giải nghiệm. Ý b áp dụng cho Bài tập 5 của Lab 1. Bài làm có đủ hai cách: lưu gộp theo `LUdec`, `LUsol` của giáo trình và tách riêng $L,U$ bằng cách đối chiếu hệ số của tích $L U$.

== Ý a. Cơ sở giải hệ bằng LU

*Bước 1 — Phân tách ma trận.* Theo trang 29–30:

$ A=L U, $

trong đó $L$ tam giác dưới với các phần tử đường chéo bằng 1, còn $U$ tam giác trên. Giải $A x=b$ bằng hai hệ tam giác:

$ L d=b, quad U x=d. $

*Bước 2 — Thế thuận.*

$ d_1=b_1/l_(11), $
$ d_k=(b_k-sum_(j=1)^(k-1) l_(k j)d_j)/l_(k k), quad k=2,...,n. $

Với cách chuẩn hóa đang dùng, $l_(k k)=1$. Vectơ $d$ là kết quả trung gian, không phải nghiệm của hệ gốc.

*Bước 3 — Thế ngược.*

$ x_n=d_n/u_(n n), $
$ x_k=(d_k-sum_(j=k+1)^n u_(k j)x_j)/u_(k k), quad k=n-1,...,1. $

Điều kiện là các phần tử trụ của quá trình phân tách khác 0. Hai cách dưới đây không đổi hàng, phù hợp với thuật toán của giáo trình và các ma trận của đề. Nếu trụ bằng 0, chương trình báo lỗi để không chia cho 0.

== Cách thứ nhất. Lưu gộp theo mã giáo trình

`LUdec` thực hiện khử thuận trên bản sao của ma trận hệ số. Các phần tử đường chéo và phía trên giữ dữ liệu $U$; phía dưới lưu các hệ số $lambda$ của $L$, không gán bằng 0 như trong Gauss. Đường chéo của $L$ bằng 1 được hiểu ngầm nên không chiếm thêm vùng lưu.

Gọi ma trận lưu gộp là $S$ để phân biệt với ma trận hệ số gốc $A$. Với từng phần tử:

$ s_(i j)=cases(l_(i j) & "nếu" i>j, u_(i j) & "nếu" i<=j). $

`LUsol(S,b)` lần lượt thực hiện thế thuận và thế ngược. Đầu vào thứ nhất phải là dữ liệu đã phân tách, không truyền trực tiếp ma trận hệ số gốc. Phần thế ngược giải riêng nghiệm cuối rồi lặp từ $n-1$ lên 1, nên vẫn dùng được khi hệ chỉ có một ẩn.

=== Code phân tách lưu gộp – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUdec.m`, dòng 1–8.
    #codly-offset(offset: 0)
    ```matlab
    function A = LUdec(A)
    [n,m] = size(A);
    if n == 0 || n ~= m, error('A phải là ma trận vuông.'); end
    for k = 1:n-1
        if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
        for i = k+1:n
            if A(i,k) ~= 0
                lambda = A(i,k)/A(k,k);
    ```
  ]

  #explanation((
    (1, "Khai báo hàm phân tách và lưu gộp hai ma trận như giáo trình."),
    (2, "Lấy kích thước ma trận hệ số."),
    (3, "Kiểm tra ma trận vuông và không rỗng."),
    (4, "Chọn từng cột để khử các phần tử bên dưới."),
    (5, "Kiểm tra phần tử trụ trước khi chia."),
    (6, "Xét các hàng dưới hàng trụ."),
    (7, "Chỉ thực hiện khử khi phần tử đang xét khác 0."),
    (8, "Tính hệ số khử lambda."),
  ))

]

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUdec.m`, dòng 9–15.
    #codly-offset(offset: 8)
    ```matlab
                A(i,k+1:n) = A(i,k+1:n)-lambda*A(k,k+1:n);
                A(i,k) = lambda;
            end
        end
    end
    if A(n,n) == 0, error('Phần tử trụ cuối bằng 0.'); end
    end
    ```
  ]

  #explanation((
    (9, "Cập nhật phần hàng nằm bên phải trụ thành dữ liệu của U."),
    (10, "Lưu lambda vào phần dưới đường chéo để giữ dữ liệu của L."),
    (11, "Kết thúc điều kiện khử phần tử khác 0."),
    (12, "Kết thúc vòng lặp qua các hàng dưới."),
    (13, "Kết thúc khâu phân tách LU."),
    (14, "Kiểm tra phần tử trụ cuối trước khi trả kết quả."),
    (15, "Kết thúc hàm; ma trận trả về chứa dữ liệu lưu gộp."),
  ))

]

=== Code giải từ dữ liệu lưu gộp – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUsol.m`, dòng 1–9.
    #codly-offset(offset: 0)
    ```matlab
    function x = LUsol(A,b)
    [n,m] = size(A);
    if n == 0 || n ~= m || numel(b) ~= n
        error('Kích thước A và b không phù hợp.');
    end
    b = b(:);
    for k = 2:n
        b(k) = b(k)-A(k,1:k-1)*b(1:k-1);
    end
    ```
  ]

  #explanation((
    (1, "Khai báo hàm giải từ ma trận LU lưu gộp và vế phải."),
    (2, "Lấy kích thước ma trận lưu gộp."),
    (3, "Kiểm tra kích thước ma trận và số phần tử vế phải."),
    (4, "Báo lỗi khi dữ liệu không phù hợp."),
    (5, "Kết thúc kiểm tra kích thước."),
    (6, "Chuyển vế phải về vectơ cột."),
    (7, "Bắt đầu thế thuận từ hàng thứ 2; hàng đầu không cần khử."),
    (8, "Cập nhật b(k) thành d(k) nhờ phần dưới đường chéo của L."),
    (9, "Kết thúc thế thuận cho hệ Ld = b."),
  ))

]

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUsol.m`, dòng 10–17.
    #codly-offset(offset: 9)
    ```matlab
    if A(n,n) == 0, error('Phần tử trụ bằng 0.'); end
    b(n) = b(n)/A(n,n);
    for k = n-1:-1:1
        if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
        b(k) = (b(k)-A(k,k+1:n)*b(k+1:n))/A(k,k);
    end
    x = b;
    end
    ```
  ]

  #explanation((
    (10, "Kiểm tra phần tử cuối trên đường chéo U."),
    (11, "Giải riêng nghiệm cuối; cách này cũng dùng được khi n = 1."),
    (12, "Thế ngược các hàng còn lại từ n−1 lên 1."),
    (13, "Kiểm tra phần tử đường chéo tại hàng đang xét."),
    (14, "Trừ các nghiệm đã biết và chia cho đường chéo của U."),
    (15, "Kết thúc thế ngược cho hệ Ux = d."),
    (16, "Gán vectơ đã cập nhật làm kết quả x."),
    (17, "Kết thúc hàm giải từ dữ liệu LU lưu gộp."),
  ))

]

== Cách thứ hai. Tách riêng L và U bằng đối chiếu hệ số

Cách này không lưu các hệ số khử vào ma trận $A$ đang sửa. Thay vào đó, khởi tạo hai ma trận riêng và tính từng hàng của $U$, từng cột của $L$. Công thức được suy ra trực tiếp từ phép nhân ma trận $A=L U$ đã học.

*Bước 1 — Viết tích theo từng phần tử.* Vì $L$ và $U$ tam giác:

$ a_(i j)=sum_(s=1)^(min(i, j)) l_(i s)u_(s j). $

*Bước 2 — Tính hàng thứ k của U.* Với $j>=k$, do $l_(k k)=1$:

$ a_(k j)=sum_(s=1)^(k-1) l_(k s)u_(s j)+u_(k j). $

Suy ra:

$ u_(k j)=a_(k j)-sum_(s=1)^(k-1) l_(k s)u_(s j), quad j=k,...,n. $

*Bước 3 — Tính cột thứ k của L.* Với $i>k$:

$ a_(i k)=sum_(s=1)^(k-1) l_(i s)u_(s k)+l_(i k)u_(k k). $

Suy ra:

$ l_(i k)=(a_(i k)-sum_(s=1)^(k-1) l_(i s)u_(s k))/u_(k k), quad i=k+1,...,n. $

Ở $k=1$, các tổng chưa có số hạng nên bằng 0. Phải tính hàng $k$ của $U$ trước cột $k$ của $L$ để đã có mẫu số $u_(k k)$. Lặp đến $k=n$ thu được hai ma trận riêng. Các công thức tính vừa suy từ $A=L U$ thực hiện yêu cầu thuật toán khác của đề bài.

*Bước 4 — Giải hai hệ tam giác.* Hàm `LUgiai(L,U,b)` áp dụng thế thuận để tìm $d$, rồi thế ngược để tìm $x$. Không dùng `inv` hoặc hàm `lu` có sẵn để thay cho phần thuật toán phải tự viết.

=== Code tách riêng L và U – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUtach.m`, dòng 1–11.
    #codly-offset(offset: 0)
    ```matlab
    function [L,U] = LUtach(A)
    [n,m] = size(A);
    if n == 0 || n ~= m, error('A phải là ma trận vuông.'); end
    L = eye(n); U = zeros(n);
    for k = 1:n
        for j = k:n
            tong = 0;
            for s = 1:k-1
                tong = tong+L(k,s)*U(s,j);
            end
            U(k,j) = A(k,j)-tong;
    ```
  ]

  #explanation((
    (1, "Khai báo thuật toán khác, trả về hai ma trận L và U riêng biệt."),
    (2, "Lấy kích thước ma trận hệ số."),
    (3, "Kiểm tra ma trận vuông, không rỗng."),
    (4, "Khởi tạo đường chéo L bằng 1 và toàn bộ U bằng 0."),
    (5, "Lần lượt xác định hàng k của U và cột k của L."),
    (6, "Duyệt các phần tử từ đường chéo đến cuối hàng k của U."),
    (7, "Khởi tạo tổng đóng góp của các cột đã tính."),
    (8, "Duyệt các chỉ số s nhỏ hơn k."),
    (9, "Cộng tích L(k,s) nhân U(s,j) vào tổng."),
    (10, "Kết thúc tổng đóng góp cho phần tử U(k,j)."),
    (11, "Tìm U(k,j) bằng đối chiếu phần tử của A = LU."),
  ))

]

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUtach.m`, dòng 12–22.
    #codly-offset(offset: 11)
    ```matlab
        end
        if U(k,k) == 0, error('Phần tử trụ bằng 0.'); end
        for i = k+1:n
            tong = 0;
            for s = 1:k-1
                tong = tong+L(i,s)*U(s,k);
            end
            L(i,k) = (A(i,k)-tong)/U(k,k);
        end
    end
    end
    ```
  ]

  #explanation((
    (12, "Kết thúc xác định hàng k của U."),
    (13, "Kiểm tra U(k,k) trước khi tính cột k của L."),
    (14, "Duyệt các phần tử dưới đường chéo ở cột k của L."),
    (15, "Khởi tạo tổng đóng góp cho phần tử L(i,k)."),
    (16, "Duyệt các chỉ số đã biết trước cột k."),
    (17, "Cộng tích L(i,s) nhân U(s,k) vào tổng."),
    (18, "Kết thúc tổng đóng góp của các phần tử đã biết."),
    (19, "Tìm L(i,k) bằng công thức suy từ A = LU."),
    (20, "Kết thúc xác định cột k của L."),
    (21, "Kết thúc vòng lặp qua các hàng và cột."),
    (22, "Kết thúc hàm, trả về L và U riêng."),
  ))

]

=== Code giải từ hai ma trận riêng – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUgiai.m`, dòng 1–12.
    #codly-offset(offset: 0)
    ```matlab
    function x = LUgiai(L,U,b)
    [n,m] = size(L);
    if n == 0 || n ~= m || ~isequal(size(U),[n n]) || numel(b) ~= n
        error('Kích thước L, U và b không phù hợp.');
    end
    b = b(:); d = zeros(n,1); x = zeros(n,1);
    for k = 1:n
        if L(k,k) == 0, error('Đường chéo L bằng 0.'); end
        tong = b(k);
        for j = 1:k-1
            tong = tong-L(k,j)*d(j);
        end
    ```
  ]

  #explanation((
    (1, "Khai báo hàm giải bằng hai ma trận tam giác L và U riêng."),
    (2, "Lấy kích thước ma trận L."),
    (3, "Kiểm tra L, U vuông cùng kích thước và vế phải phù hợp."),
    (4, "Báo lỗi nếu các kích thước không khớp."),
    (5, "Kết thúc khâu kiểm tra dữ liệu."),
    (6, "Chuẩn hóa b thành cột; khởi tạo vectơ d và x."),
    (7, "Thế thuận từ hàng đầu đến hàng cuối của L."),
    (8, "Kiểm tra đường chéo L trước phép chia."),
    (9, "Khởi tạo tử số bằng vế phải b(k)."),
    (10, "Duyệt các phần tử d đã tính ở các hàng trước."),
    (11, "Trừ đóng góp của các phần tử đã biết khỏi tử số."),
    (12, "Kết thúc tổng của bước thế thuận."),
  ))

]

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `LUgiai.m`, dòng 13–23.
    #codly-offset(offset: 12)
    ```matlab
        d(k) = tong/L(k,k);
    end
    for k = n:-1:1
        if U(k,k) == 0, error('Đường chéo U bằng 0.'); end
        tong = d(k);
        for j = k+1:n
            tong = tong-U(k,j)*x(j);
        end
        x(k) = tong/U(k,k);
    end
    end
    ```
  ]

  #explanation((
    (13, "Chia cho đường chéo L để tìm d(k)."),
    (14, "Kết thúc giải hệ Ld = b."),
    (15, "Thế ngược từ hàng cuối đến hàng đầu của U."),
    (16, "Kiểm tra đường chéo U trước phép chia."),
    (17, "Khởi tạo tử số bằng d(k) vừa tìm ở thế thuận."),
    (18, "Duyệt các nghiệm x đã biết ở các hàng dưới."),
    (19, "Trừ các đóng góp U(k,j) nhân x(j)."),
    (20, "Kết thúc tổng của bước thế ngược."),
    (21, "Chia cho đường chéo U để tìm x(k)."),
    (22, "Kết thúc giải hệ Ux = d."),
    (23, "Kết thúc hàm, trả về vectơ nghiệm."),
  ))

]

#pagebreak()
== Ý b. Áp dụng cho mạch cầu của Lab 1

Mạch ở trang 7 có nguồn áp 10 V và điện trở cầu $R_B=5 "Ω"$. Cần tìm dòng $I$ theo mũi tên từ trái sang phải. Hai cách LU đều dùng cùng phương trình vòng và cùng vế phải.

#picture(
  "mach_cau.png",
  [Mạch cầu và chiều dòng cần tìm, trích giáo trình (trang 7)],
)

#picture(
  "dong_vong.png",
  [Chiều ba dòng vòng dùng để lập hệ, trích giáo trình (trang 7)],
)

*Bước 1 — Lập hệ theo chiều dòng vòng của giáo trình.*

$ (10+30)I_1-10I_2-30I_3=10, $
$ -10I_1+(10+15+5)I_2-5I_3=0, $
$ -30I_1-5I_2+(5+30+30)I_3=0. $

Trong dạng ma trận, $A$ có đơn vị Ω, các dòng có đơn vị A và $b$ có đơn vị V:

$ A=mat(40, -10, -30; -10, 30, -5; -30, -5, 65), $
$ b=vec(10, 0, 0), quad x=vec(I_1, I_2, I_3), quad A x=b. $

*Bước 2 — Tính hàng 1 của U và cột 1 của L.* Do các tổng ban đầu bằng 0:

$ u_(11)=40, quad u_(12)=-10, quad u_(13)=-30, $
$ l_(21)=(-10)/40=-1/4, quad l_(31)=(-30)/40=-3/4. $

*Bước 3 — Tính hàng 2 của U và cột 2 của L.*

$ u_(22)=30-l_(21)u_(12)=30-(-1/4)(-10)=55/2, $
$ u_(23)=-5-l_(21)u_(13)=-5-(-1/4)(-30)=-25/2, $
$ l_(32)=(-5-l_(31)u_(12))/u_(22)=(-5-(-3/4)(-10))/(55/2)=-5/11. $

*Bước 4 — Tính phần tử cuối của U.*

$ u_(33)=65-l_(31)u_(13)-l_(32)u_(23), $
$ u_(33)=65-(-3/4)(-30)-(-5/11)(-25/2)=405/11. $

Kết quả phân tách là:

$ L=mat(1, 0, 0; -1/4, 1, 0; -3/4, -5/11, 1), $
$ U=mat(40, -10, -30; 0, 55/2, -25/2; 0, 0, 405/11). $

*Bước 5 — Kiểm tra trực tiếp phép nhân.*

$
  L U=mat(40, -10, -30; -10, 5/2+55/2, 15/2-25/2; -30, 15/2-25/2, 45/2+125/22+405/11),
$
$ L U=mat(40, -10, -30; -10, 30, -5; -30, -5, 65)=A. $

Ma trận lưu gộp tương ứng của cách thứ nhất là:

$ S=mat(40, -10, -30; -1/4, 55/2, -25/2; -3/4, -5/11, 405/11). $

Hai cách có cùng $L,U$; sự khác nhau nằm ở cách tính từng phần tử và tổ chức lưu trữ, không làm thay đổi hệ phải giải.

*Bước 6 — Thế thuận để tìm d.*

$ d_1=10, $
$ d_2=0-l_(21)d_1=0-(-1/4)10=5/2, $
$ d_3=0-l_(31)d_1-l_(32)d_2=15/2+25/22=95/11. $

Do đó $d=vec(10, 5/2, 95/11)$ V. Tiếp theo giải $U x=d$ từ hàng cuối:

$ I_3=(95/11)/(405/11)=19/81 approx 0","234567901235 "A", $
$ I_2=(5/2+(25/2)I_3)/(55/2)=(5+25I_3)/55=16/81 approx 0","197530864198 "A", $
$ I_1=(10+10I_2+30I_3)/40=77/162 approx 0","475308641975 "A". $

*Bước 7 — Xác định dòng qua điện trở cầu.* Trên nhánh cầu, $I_3$ hướng sang phải còn $I_2$ hướng sang trái. Dòng theo mũi tên đề bài là:

$ I=I_3-I_2=19/81-16/81=1/27 "A" approx 37","037037037 "mA". $

Dòng cầu dương, tức đi từ trái sang phải. Không lấy $I_2$ hoặc $I_3$ riêng làm dòng qua điện trở chung của hai vòng.

*Bước 8 — Kiểm tra ba phương trình vòng.*

$ 40I_1-10I_2-30I_3=1540/81-160/81-570/81=10 "V", $
$ -10I_1+30I_2-5I_3=-385/81+480/81-95/81=0 "V", $
$ -30I_1-5I_2+65I_3=-1155/81-80/81+1235/81=0 "V". $

Kiểm tra thêm bằng định luật Ohm trên nhánh cầu. Gọi điện thế giữa nhánh trái và nhánh phải là $V_L,V_R$:

$ V_L=10-10(I_1-I_2)=65/9 "V", $
$ V_R=10-15I_2=190/27 "V", $
$ (V_L-V_R)/5=((65/9)-(190/27))/5=1/27 "A". $

Kết quả kiểm tra này khớp chiều dòng và giá trị từ hai dòng vòng.

== Code áp dụng LU – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `bai2_lu.m`, dòng 1–10.
    #codly-offset(offset: 0)
    ```matlab
    clear; clc; close all;
    format long g;
    A = [40 -10 -30; -10 30 -5; -30 -5 65];
    b = [10;0;0];
    S = LUdec(A);
    Iv_gop = LUsol(S,b);
    [L,U] = LUtach(A);
    Iv = LUgiai(L,U,b);
    I = Iv(3)-Iv(2);
    phan_du = A*Iv-b;
    ```
  ]

  #explanation((
    (1, "Chuẩn bị môi trường làm việc mới cho bài LU."),
    (2, "Chọn cách hiển thị số với độ chính xác dài."),
    (3, "Nhập ma trận điện trở của ba phương trình vòng."),
    (4, "Nhập vectơ nguồn áp, đơn vị V."),
    (5, "Phân tách bằng cách lưu gộp dựa trên mã giáo trình."),
    (6, "Giải nghiệm bằng hàm LUsol với dữ liệu lưu gộp."),
    (7, "Dùng thuật toán khác để tách riêng ma trận L và U."),
    (8, "Giải thế thuận và thế ngược từ hai ma trận riêng."),
    (9, "Tính dòng cầu hướng sang phải bằng I3 trừ I2."),
    (10, "Tính phần dư của hệ vòng bằng dữ kiện gốc."),
  ))

]

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `bai2_lu.m`, dòng 11–20.
    #codly-offset(offset: 10)
    ```matlab
    doi_chieu = A\b;
    disp('Ma trận lưu gộp S:'); disp(S);
    disp('Ma trận L:'); disp(L);
    disp('Ma trận U:'); disp(U);
    disp('Dòng vòng I1, I2, I3 (A):'); disp(Iv);
    fprintf('Dòng qua điện trở cầu (A): %.12f\n',I);
    fprintf('Dòng qua điện trở cầu (mA): %.9f\n',1000*I);
    disp('Phần dư A*Iv-b (V):'); disp(phan_du);
    fprintf('Sai lệch hai cách LU: %.3e\n',max(abs(Iv-Iv_gop)));
    fprintf('Sai lệch với phép chia trái: %.3e\n',max(abs(Iv-doi_chieu)));
    ```
  ]

  #explanation((
    (11, "Dùng phép chia trái chỉ để kiểm chứng hai cách LU."),
    (12, "In ma trận chứa dữ liệu lưu gộp."),
    (13, "In ma trận tam giác dưới L."),
    (14, "In ma trận tam giác trên U."),
    (15, "In ba dòng vòng, đơn vị A."),
    (16, "In dòng qua điện trở cầu với 12 chữ số thập phân."),
    (17, "Đổi dòng sang mA rồi in với 9 chữ số thập phân."),
    (18, "In phần dư ba phương trình vòng, đơn vị V."),
    (19, "In sai lệch lớn nhất giữa hai cách giải LU."),
    (20, "In sai lệch lớn nhất so với phép chia trái."),
  ))

]

== Kết quả MATLAB và đối chiếu

#figure(
  table(
    columns: (0.65fr, 1fr, 1.4fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Đại lượng*], [*Giá trị chính xác*], [*Kết quả MATLAB (A)*]),
    [$I_1$], [$77/162$], [0,475308641975],
    [$I_2$], [$16/81$], [0,197530864198],
    [$I_3$], [$19/81$], [0,234567901235],
    [$I$], [$1/27$], [0,037037037037],
  ),
  caption: [Dòng vòng và dòng qua điện trở cầu tính bằng LU],
  supplement: [Bảng],
)

#figure(
  table(
    columns: (1fr, 1.5fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Phương trình*], [*Phần dư (V)*]),
    [Vòng 1], [$1","776357 times 10^(-15)$],
    [Vòng 2], [$-8","881784 times 10^(-16)$],
    [Vòng 3], [0],
  ),
  caption: [Phần dư tính bằng ma trận điện trở và nguồn áp gốc],
  supplement: [Bảng],
)

#figure(
  table(
    columns: (1.6fr, 1fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Nội dung kiểm tra*], [*Sai lệch lớn nhất*]),
    [$L U-A$], [0 Ω],
    [Hai cách LU], [0 A],
    [LU và phép chia trái], [0 A],
  ),
  caption: [Đối chiếu số thực trong lần chạy MATLAB của bài làm],
  supplement: [Bảng],
)

Các giá trị 0 ở bảng đối chiếu là kết quả tính số trong lần chạy này; không khẳng định mọi phép tính LU luôn cho sai số bằng 0. Phần dư vòng lớn nhất khoảng $1","776 times 10^(-15)$ V, phù hợp với sai khác làm tròn số thực. Việc thay nghiệm phân số vào ba phương trình và kiểm tra điện áp nhánh cầu là kiểm chứng đại số độc lập.

#pagebreak()
= Tổ chức mã và phạm vi hoàn thành

== Chạy toàn bài

Đặt 8 tệp MATLAB của Bài 4 trong cùng thư mục làm việc. Chạy `bai1_gauss.m` để xem điện thế nút, `bai2_lu.m` để xem hai cách LU và dòng cầu, hoặc chạy `run_all_lab4.m` để thực hiện lần lượt cả hai bài. Các script tự khai báo dữ kiện; không cần lấy mã hay biến đã tạo từ Lab 1.

`Gauss.m` dùng ma trận hệ số gốc và vế phải. `LUsol.m` dùng ma trận đã phân tách bởi `LUdec.m`. `LUgiai.m` dùng hai ma trận trả về từ `LUtach.m`. Các lệnh `A\b` trong script chỉ làm kiểm chứng, không thay phần khử Gauss hoặc phân tách LU tự viết.

== Code chạy toàn bài – giải thích từng dòng

#block(breakable: false)[

  #block(breakable: false)[
    #set par(first-line-indent: 0pt)
    Tệp `run_all_lab4.m`, dòng 1–2.
    #codly-offset(offset: 0)
    ```matlab
    bai1_gauss;
    bai2_lu;
    ```
  ]

  #explanation((
    (1, "Chạy bài Gauss áp dụng cho mạch điện thế nút."),
    (2, "Chạy bài LU áp dụng cho mạch cầu."),
  ))

]

== Đối chiếu yêu cầu của giáo trình

#figure(
  table(
    columns: (0.9fr, 2fr),
    inset: (x: 5pt, y: 4pt),
    stroke: 0.45pt,
    table.header([*Yêu cầu*], [*Nội dung đã thực hiện*]),
    [Bài tập 1, ý c], [Hàm Gauss: khử thuận và thế ngược.],
    [Bài tập 1, ý d], [Áp dụng cho ba điện thế nút ở Bài tập 4 của Lab 1.],
    [Bài tập 2, ý a],
    [LU lưu gộp theo giáo trình và thuật toán tách riêng L, U.],

    [Bài tập 2, ý b], [Giải ba dòng vòng và dòng cầu ở Bài tập 5 của Lab 1.],
  ),
  caption: [Phạm vi hoàn thành Bài 4],
  supplement: [Bảng],
)

Các hàm, hai script áp dụng và script chạy toàn bài đã được kiểm thử trên MATLAB R2025b Update 7. Ngoài dữ kiện đề, đã kiểm tra vế phải hàng/cột, hệ một ẩn, hệ bốn ẩn và thông báo lỗi khi phần tử trụ bằng 0 hoặc kích thước không phù hợp. Các kiểm tra bổ sung chỉ xác nhận cách viết hàm; không đưa hệ khác vào phạm vi bài tập.

Kết quả chính: $V_1=2830/7$ V, $V_2=350$ V, $V_3=2890/7$ V và dòng cầu $I=1/27$ A hướng sang phải. Báo cáo PDF nộp riêng; ZIP chỉ chứa các tệp MATLAB của Bài 4.

#import "../style_lab5_8.typ": giaithich
#import "@preview/codly:1.3.0": codly-offset

#block(breakable: false)[
  #codly-offset(offset: 0)
  #raw(
    "classdef ThucHanhAppDesigner9B < matlab.apps.AppBase\n    properties (Access = public)\n        UIFigure matlab.ui.Figure\n        Trang matlab.ui.container.TabGroup\n        TrangRLC matlab.ui.container.Tab\n        TrangMOS matlab.ui.container.Tab\n        TrangSong matlab.ui.container.Tab\n        NhanDienTro matlab.ui.control.Label\n        DienTro matlab.ui.control.NumericEditField\n        NhanDienCam matlab.ui.control.Label\n        DienCam matlab.ui.control.NumericEditField",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([1], [Khai báo lớp ứng dụng kế thừa AppBase.]),
    ([2], [Mở phần khai báo các đối tượng giao diện của ứng dụng.]),
    ([3], [Khai báo thuộc tính cho cửa sổ ứng dụng.]),
    ([4], [Khai báo thuộc tính cho nhóm ba thẻ.]),
    ([5], [Khai báo thuộc tính cho thẻ Mạch RLC nối tiếp.]),
    ([6], [Khai báo thuộc tính cho thẻ MOSFET kênh N.]),
    ([7], [Khai báo thuộc tính cho thẻ Máy tạo dạng sóng.]),
    ([8], [Khai báo thuộc tính cho nhãn điện trở R.]),
    ([9], [Khai báo thuộc tính cho ô điện trở R.]),
    ([10], [Khai báo thuộc tính cho nhãn điện cảm L.]),
    ([11], [Khai báo thuộc tính cho ô điện cảm L.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 11)
  #raw(
    "        NhanDienDung matlab.ui.control.Label\n        DienDung matlab.ui.control.NumericEditField\n        NutRLC matlab.ui.control.Button\n        TrucRLC matlab.ui.control.UIAxes\n        KetQuaRLC matlab.ui.control.Label\n        NhanMuCox matlab.ui.control.Label\n        MuCox matlab.ui.control.NumericEditField\n        NhanDienApNguong matlab.ui.control.Label\n        DienApNguong matlab.ui.control.NumericEditField\n        NhanLambda matlab.ui.control.Label\n        Lambda matlab.ui.control.NumericEditField\n        NhanChieuRong matlab.ui.control.Label\n        ChieuRong matlab.ui.control.NumericEditField\n        NhanChieuDai matlab.ui.control.Label",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([12], [Khai báo thuộc tính cho nhãn điện dung C.]),
    ([13], [Khai báo thuộc tính cho ô điện dung C.]),
    ([14], [Khai báo thuộc tính cho nút vẽ tổng trở.]),
    ([15], [Khai báo thuộc tính cho trục tổng trở.]),
    ([16], [Khai báo thuộc tính cho ghi chú điểm ω = 0.]),
    ([17], [Khai báo thuộc tính cho nhãn hệ số μₙCₒₓ.]),
    ([18], [Khai báo thuộc tính cho ô hệ số μₙCₒₓ.]),
    ([19], [Khai báo thuộc tính cho nhãn điện áp ngưỡng.]),
    ([20], [Khai báo thuộc tính cho ô điện áp ngưỡng.]),
    ([21], [Khai báo thuộc tính cho nhãn hệ số λ.]),
    ([22], [Khai báo thuộc tính cho ô hệ số λ.]),
    ([23], [Khai báo thuộc tính cho nhãn chiều rộng W.]),
    ([24], [Khai báo thuộc tính cho ô chiều rộng W.]),
    ([25], [Khai báo thuộc tính cho nhãn chiều dài L.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 25)
  #raw(
    "        ChieuDai matlab.ui.control.NumericEditField\n        NutMOS matlab.ui.control.Button\n        TrucMOS matlab.ui.control.UIAxes\n        NhanLoai matlab.ui.control.Label\n        LoaiSong matlab.ui.control.DiscreteKnob\n        NhanBienDo matlab.ui.control.Label\n        BienDo matlab.ui.control.Knob\n        NhanTanSo matlab.ui.control.Label\n        TanSo matlab.ui.control.Knob\n        NhanDonVi matlab.ui.control.Label\n        DonVi matlab.ui.control.Switch\n        NhanThoiGian matlab.ui.control.Label\n        ThoiGian matlab.ui.control.Knob\n        TrucSong matlab.ui.control.UIAxes",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([26], [Khai báo thuộc tính cho ô chiều dài L.]),
    ([27], [Khai báo thuộc tính cho nút vẽ đặc tuyến.]),
    ([28], [Khai báo thuộc tính cho trục đặc tuyến MOSFET.]),
    ([29], [Khai báo thuộc tính cho nhãn núm loại sóng.]),
    ([30], [Khai báo thuộc tính cho núm chọn dạng sóng.]),
    ([31], [Khai báo thuộc tính cho nhãn núm biên độ.]),
    ([32], [Khai báo thuộc tính cho núm biên độ.]),
    ([33], [Khai báo thuộc tính cho nhãn núm tần số.]),
    ([34], [Khai báo thuộc tính cho núm tần số.]),
    ([35], [Khai báo thuộc tính cho nhãn công tắc đơn vị.]),
    ([36], [Khai báo thuộc tính cho công tắc đơn vị tần số.]),
    ([37], [Khai báo thuộc tính cho nhãn núm thời gian.]),
    ([38], [Khai báo thuộc tính cho núm thời gian.]),
    ([39], [Khai báo thuộc tính cho trục chính của máy tạo sóng.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 39)
  #raw(
    "        TrucChiTiet matlab.ui.control.UIAxes\n        KetQuaSong matlab.ui.control.Label\n    end\n\n    methods (Access = private)\n        function RlcPushed(app, event)\n            [omega,z] = TongTro9B(app.DienTro.Value, ...\n                app.DienCam.Value, app.DienDung.Value);\n            ax = app.TrucRLC;\n            plot(ax, omega, abs(z), 'LineWidth', 1.6);\n            grid(ax, 'on');\n            xlim(ax, [0 2*pi]);\n            title(ax, 'Độ lớn tổng trở mạch RLC nối tiếp');\n            xlabel(ax, 'Tần số góc ω (rad/s)');",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([40], [Khai báo thuộc tính cho trục xem chi tiết tám chu kỳ đầu.]),
    ([41], [Khai báo thuộc tính cho ô thông số của đồ thị dạng sóng.]),
    ([42], [Kết thúc phần khai báo thuộc tính của giao diện.]),
    ([44], [Mở phần hàm xử lý nội bộ của ứng dụng.]),
    ([45], [Khai báo hàm xử lý sự kiện RlcPushed.]),
    (
      [46],
      [Gọi hàm tính tổng trở với điện trở từ ô R và nối tiếp danh sách đối số.],
    ),
    ([47], [Truyền nốt điện cảm tính bằng H và điện dung tính bằng µF.]),
    ([48], [Lấy trục vẽ của thẻ RLC.]),
    ([49], [Vẽ môđun của tổng trở phức theo tần số góc.]),
    ([50], [Bật lưới để đọc các giá trị trên trục.]),
    ([51], [Đặt miền trục ngang từ 0 đến 2π rad/s.]),
    ([52], [Đặt tiêu đề đồ thị.]),
    ([53], [Ghi đại lượng và đơn vị của trục hoành.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 53)
  #raw(
    "            ylabel(ax, '|Z(jω)| (Ω)');\n            msg = 'ω = 0 không xác định.  |Z(2π)| = %.3f Ω';\n            app.KetQuaRLC.Text = sprintf(msg, abs(z(end)));\n        end\n        function MosPushed(app, event)\n            [vds,vgs,ids,baoHoa] = DongMOSFET9B(app.MuCox.Value, ...\n                app.DienApNguong.Value, app.Lambda.Value, ...\n                app.ChieuRong.Value, app.ChieuDai.Value);\n            ax = app.TrucMOS;\n            cla(ax);\n            hold(ax, 'on');\n            for j = 1:numel(vgs)\n                x = vds;\n                y = ids(j,:);",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([54], [Ghi độ lớn tổng trở theo ôm trên trục tung.]),
    ([55], [Lập mẫu chú thích cho điểm 0 và đầu mút 2π rad/s.]),
    ([56], [Hiển thị độ lớn tổng trở tại mẫu cuối với ba chữ số thập phân.]),
    ([57], [Kết thúc hàm RlcPushed.]),
    ([58], [Khai báo hàm xử lý sự kiện MosPushed.]),
    (
      [59],
      [Gọi hàm tính dòng MOSFET, nhận các vectơ điện áp, ma trận dòng và mặt nạ bão hòa.],
    ),
    ([60], [Truyền điện áp ngưỡng và hệ số điều biến chiều dài kênh.]),
    ([61], [Truyền W và L cùng đơn vị µm.]),
    ([62], [Chọn trục vẽ đặc tuyến trên thẻ MOSFET.]),
    ([63], [Xóa các đường thuộc bộ thông số trước.]),
    ([64], [Giữ lại các đường khi vẽ bốn giá trị điện áp cổng.]),
    ([65], [Lặp qua từng giá trị điện áp cổng.]),
    ([66], [Sao chép các hoành độ của đường đang vẽ.]),
    ([67], [Lấy hàng dòng tương ứng điện áp cổng.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 67)
  #raw(
    "                k = find(baoHoa(j,:), 1);\n                if ~isempty(k) && k > 1\n                    x = [x(1:k-1) NaN x(k:end)];\n                    y = [y(1:k-1) NaN y(k:end)];\n                end\n                plot(ax, x, y, '.-', 'LineWidth', 1.4, ...\n                    'DisplayName', sprintf('V_{GS} = %.1f V',vgs(j)));\n            end\n            hold(ax, 'off');\n            grid(ax, 'on');\n            xlim(ax, [0 5]);\n            title(ax, 'Đặc tuyến MOSFET kênh N');\n            xlabel(ax, 'V_{DS} (V)');\n            ylabel(ax, 'I_{DS} (µA)');",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([68], [Lấy chỉ số mẫu bão hòa đầu tiên.]),
    ([69], [Chèn dấu ngắt khi có cả hai miền trên đường.]),
    ([70], [Chèn NaN giữa hai đoạn của trục hoành để MATLAB ngắt nét.]),
    ([71], [Chèn NaN cùng vị trí để giữ từng cặp tọa độ.]),
    ([72], [Kết thúc khối chèn điểm ngắt.]),
    (
      [73],
      [Vẽ đường qua các điểm cùng miền, đồng thời đánh dấu các điểm tính được.],
    ),
    ([74], [Đặt chú giải riêng theo điện áp cổng của đường.]),
    ([75], [Kết thúc vòng lặp qua bốn điện áp cổng.]),
    ([76], [Trả trục về chế độ vẽ thông thường.]),
    ([77], [Bật lưới để so sánh các đường.]),
    ([78], [Giới hạn trục điện áp máng trong đề.]),
    ([79], [Đặt tên đồ thị đặc tuyến.]),
    ([80], [Ghi điện áp máng–nguồn theo vôn.]),
    ([81], [Ghi dòng máng–nguồn theo microampe.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 81)
  #raw(
    "            legend(ax, 'Location', 'northwest');\n        end\n        function SongChanged(app, event)\n            VeDangSong9B(app);\n        end\n        function startupFcn(app)\n            RlcPushed(app, []);\n            MosPushed(app, []);\n            VeDangSong9B(app);\n        end\n    end\n\n    methods (Access = private)\n        function createComponents(app)",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([82], [Đặt chú giải ở góc trên bên trái.]),
    ([83], [Kết thúc hàm MosPushed.]),
    ([84], [Khai báo hàm xử lý sự kiện SongChanged.]),
    ([85], [Dùng chung hàm đọc tham số, tính và vẽ cho năm điều khiển.]),
    ([86], [Kết thúc hàm SongChanged.]),
    ([87], [Khai báo hàm khởi tạo khi chạy ứng dụng.]),
    ([88], [Tính và vẽ tổng trở với các giá trị mặc định.]),
    ([89], [Tính và vẽ bốn đặc tuyến với các tham số mặc định.]),
    ([90], [Vẽ dạng sóng mặc định ở thẻ máy tạo sóng.]),
    ([91], [Kết thúc hàm startupFcn.]),
    ([92], [Kết thúc phần hàm xử lý nội bộ.]),
    ([94], [Mở phần phương thức dựng giao diện.]),
    ([95], [Khai báo hàm tạo cây đối tượng giao diện.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 95)
  #raw(
    "            app.UIFigure = uifigure('Visible', 'off');\n            app.UIFigure.Position = [96 90 936 555];\n            app.UIFigure.Name = 'Thực hành MATLAB App Designer – Bài 9B';\n            app.UIFigure.Theme = 'light';\n            app.UIFigure.Color = [1 1 1];\n\n            app.Trang = uitabgroup(app.UIFigure);\n            app.Trang.Position = [10 10 916 535];\n\n            app.TrangRLC = uitab(app.Trang);\n            app.TrangRLC.Title = 'Mạch RLC nối tiếp';\n\n            app.TrangMOS = uitab(app.Trang);\n            app.TrangMOS.Title = 'MOSFET kênh N';",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([96], [Tạo cửa sổ ứng dụng.]),
    ([97], [Đặt vị trí và kích thước của cửa sổ ứng dụng theo pixel.]),
    ([98], [Đặt tiêu đề cửa sổ cho Bài 9B.]),
    ([99], [Dùng giao diện sáng để đọc các đồ thị khi in.]),
    ([100], [Đặt nền trắng cho cửa sổ.]),
    ([102], [Tạo nhóm ba thẻ.]),
    ([103], [Đặt vị trí và kích thước của nhóm ba thẻ theo pixel.]),
    ([105], [Tạo thẻ Mạch RLC nối tiếp.]),
    ([106], [Đặt tên thẻ “Mạch RLC nối tiếp”.]),
    ([108], [Tạo thẻ MOSFET kênh N.]),
    ([109], [Đặt tên thẻ “MOSFET kênh N”.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 110)
  #raw(
    "            app.TrangSong = uitab(app.Trang);\n            app.TrangSong.Title = 'Máy tạo dạng sóng';\n\n            app.NhanDienTro = uilabel(app.TrangRLC);\n            app.NhanDienTro.Position = [23 419 118 24];\n            app.NhanDienTro.Text = 'R (Ω)';\n            app.NhanDienTro.FontName = 'Times New Roman';\n            app.NhanDienTro.FontSize = 15;\n\n            app.DienTro = uieditfield(app.TrangRLC, 'numeric');\n            app.DienTro.Position = [144 419 86 24];\n            app.DienTro.Value = 100;\n            app.DienTro.Limits = [0 Inf];",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([111], [Tạo thẻ Máy tạo dạng sóng.]),
    ([112], [Đặt tên thẻ “Máy tạo dạng sóng”.]),
    ([114], [Tạo nhãn điện trở R.]),
    ([115], [Đặt vị trí và kích thước của nhãn điện trở R theo pixel.]),
    ([116], [Hiển thị nhãn “R (Ω)”.]),
    ([117], [Đặt phông Times New Roman cho nhãn điện trở R.]),
    ([118], [Đặt cỡ chữ của nhãn điện trở R.]),
    ([120], [Tạo ô điện trở R.]),
    ([121], [Đặt vị trí và kích thước của ô điện trở R theo pixel.]),
    ([122], [Đặt giá trị ban đầu của điện trở R là 100.]),
    ([123], [Giới hạn điện trở R về miền không âm.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 123)
  #raw(
    "            app.DienTro.FontName = 'Times New Roman';\n            app.DienTro.FontSize = 15;\n\n            app.NhanDienCam = uilabel(app.TrangRLC);\n            app.NhanDienCam.Position = [23 372 118 24];\n            app.NhanDienCam.Text = 'L (H)';\n            app.NhanDienCam.FontName = 'Times New Roman';\n            app.NhanDienCam.FontSize = 15;\n\n            app.DienCam = uieditfield(app.TrangRLC, 'numeric');\n            app.DienCam.Position = [144 372 86 24];\n            app.DienCam.Value = 4;\n            app.DienCam.Limits = [0 Inf];\n            app.DienCam.FontName = 'Times New Roman';",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([124], [Đặt phông Times New Roman cho ô điện trở R.]),
    ([125], [Đặt cỡ chữ của ô điện trở R.]),
    ([127], [Tạo nhãn điện cảm L.]),
    ([128], [Đặt vị trí và kích thước của nhãn điện cảm L theo pixel.]),
    ([129], [Hiển thị nhãn “L (H)”.]),
    ([130], [Đặt phông Times New Roman cho nhãn điện cảm L.]),
    ([131], [Đặt cỡ chữ của nhãn điện cảm L.]),
    ([133], [Tạo ô điện cảm L.]),
    ([134], [Đặt vị trí và kích thước của ô điện cảm L theo pixel.]),
    ([135], [Đặt giá trị ban đầu của điện cảm L là 4.]),
    ([136], [Giới hạn điện cảm L về miền không âm.]),
    ([137], [Đặt phông Times New Roman cho ô điện cảm L.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 137)
  #raw(
    "            app.DienCam.FontSize = 15;\n\n            app.NhanDienDung = uilabel(app.TrangRLC);\n            app.NhanDienDung.Position = [23 325 118 24];\n            app.NhanDienDung.Text = 'C (µF)';\n            app.NhanDienDung.FontName = 'Times New Roman';\n            app.NhanDienDung.FontSize = 15;\n\n            app.DienDung = uieditfield(app.TrangRLC, 'numeric');\n            app.DienDung.Position = [144 325 86 24];\n            app.DienDung.Value = 1;\n            app.DienDung.Limits = [0 Inf];\n            app.DienDung.LowerLimitInclusive = 'off';\n            app.DienDung.FontName = 'Times New Roman';",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([138], [Đặt cỡ chữ của ô điện cảm L.]),
    ([140], [Tạo nhãn điện dung C.]),
    ([141], [Đặt vị trí và kích thước của nhãn điện dung C theo pixel.]),
    ([142], [Hiển thị nhãn “C (µF)”.]),
    ([143], [Đặt phông Times New Roman cho nhãn điện dung C.]),
    ([144], [Đặt cỡ chữ của nhãn điện dung C.]),
    ([146], [Tạo ô điện dung C.]),
    ([147], [Đặt vị trí và kích thước của ô điện dung C theo pixel.]),
    ([148], [Đặt giá trị ban đầu của điện dung C là 1.]),
    ([149], [Giới hạn điện dung C về miền không âm.]),
    ([150], [Yêu cầu điện dung C dương.]),
    ([151], [Đặt phông Times New Roman cho ô điện dung C.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 151)
  #raw(
    "            app.DienDung.FontSize = 15;\n\n            app.NutRLC = uibutton(app.TrangRLC, 'push');\n            app.NutRLC.Position = [23 265 207 34];\n            app.NutRLC.Text = 'Vẽ tổng trở';\n            app.NutRLC.FontName = 'Times New Roman';\n            app.NutRLC.FontSize = 15;\n            app.NutRLC.ButtonPushedFcn = createCallbackFcn(app, @RlcPushed, true);\n\n            app.TrucRLC = uiaxes(app.TrangRLC);\n            app.TrucRLC.Position = [242 62 651 408];\n            app.TrucRLC.FontName = 'Times New Roman';\n            app.TrucRLC.FontSize = 15;\n",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([152], [Đặt cỡ chữ của ô điện dung C.]),
    ([154], [Tạo nút vẽ tổng trở.]),
    ([155], [Đặt vị trí và kích thước của nút vẽ tổng trở theo pixel.]),
    ([156], [Đặt nhãn hiển thị của nút vẽ tổng trở.]),
    ([157], [Đặt phông Times New Roman cho nút vẽ tổng trở.]),
    ([158], [Đặt cỡ chữ của nút vẽ tổng trở.]),
    ([159], [Nối nút với thủ tục tính và vẽ tổng trở.]),
    ([161], [Tạo trục tổng trở.]),
    ([162], [Đặt vị trí và kích thước của trục tổng trở theo pixel.]),
    ([163], [Đặt phông Times New Roman cho trục tổng trở.]),
    ([164], [Đặt cỡ chữ của trục tổng trở.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 165)
  #raw(
    "            app.KetQuaRLC = uilabel(app.TrangRLC);\n            app.KetQuaRLC.Position = [23 13 862 26];\n            app.KetQuaRLC.Text = 'ω = 0: tổng trở không xác định';\n            app.KetQuaRLC.FontName = 'Times New Roman';\n            app.KetQuaRLC.FontSize = 15;\n\n            app.NhanMuCox = uilabel(app.TrangMOS);\n            app.NhanMuCox.Position = [23 419 118 24];\n            app.NhanMuCox.Text = 'μₙCₒₓ (µA/V²)';\n            app.NhanMuCox.FontName = 'Times New Roman';\n            app.NhanMuCox.FontSize = 15;\n\n            app.MuCox = uieditfield(app.TrangMOS, 'numeric');\n            app.MuCox.Position = [144 419 86 24];",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([166], [Tạo ghi chú điểm ω = 0.]),
    ([167], [Đặt vị trí và kích thước của ghi chú điểm ω = 0 theo pixel.]),
    ([168], [Hiển thị nhãn “ω = 0: tổng trở không xác định”.]),
    ([169], [Đặt phông Times New Roman cho ghi chú điểm ω = 0.]),
    ([170], [Đặt cỡ chữ của ghi chú điểm ω = 0.]),
    ([172], [Tạo nhãn hệ số μₙCₒₓ.]),
    ([173], [Đặt vị trí và kích thước của nhãn hệ số μₙCₒₓ theo pixel.]),
    ([174], [Hiển thị nhãn “μₙCₒₓ (µA/V²)”.]),
    ([175], [Đặt phông Times New Roman cho nhãn hệ số μₙCₒₓ.]),
    ([176], [Đặt cỡ chữ của nhãn hệ số μₙCₒₓ.]),
    ([178], [Tạo ô hệ số μₙCₒₓ.]),
    ([179], [Đặt vị trí và kích thước của ô hệ số μₙCₒₓ theo pixel.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 179)
  #raw(
    "            app.MuCox.Value = 200;\n            app.MuCox.Limits = [0 Inf];\n            app.MuCox.LowerLimitInclusive = 'off';\n            app.MuCox.FontName = 'Times New Roman';\n            app.MuCox.FontSize = 15;\n\n            app.NhanDienApNguong = uilabel(app.TrangMOS);\n            app.NhanDienApNguong.Position = [23 374 118 24];\n            app.NhanDienApNguong.Text = 'Vₜ (V)';\n            app.NhanDienApNguong.FontName = 'Times New Roman';\n            app.NhanDienApNguong.FontSize = 15;\n\n            app.DienApNguong = uieditfield(app.TrangMOS, 'numeric');\n            app.DienApNguong.Position = [144 374 86 24];",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([180], [Đặt giá trị ban đầu của hệ số μₙCₒₓ là 200.]),
    ([181], [Giới hạn hệ số μₙCₒₓ về miền không âm.]),
    ([182], [Yêu cầu hệ số μₙCₒₓ dương.]),
    ([183], [Đặt phông Times New Roman cho ô hệ số μₙCₒₓ.]),
    ([184], [Đặt cỡ chữ của ô hệ số μₙCₒₓ.]),
    ([186], [Tạo nhãn điện áp ngưỡng.]),
    ([187], [Đặt vị trí và kích thước của nhãn điện áp ngưỡng theo pixel.]),
    ([188], [Hiển thị nhãn “Vₜ (V)”.]),
    ([189], [Đặt phông Times New Roman cho nhãn điện áp ngưỡng.]),
    ([190], [Đặt cỡ chữ của nhãn điện áp ngưỡng.]),
    ([192], [Tạo ô điện áp ngưỡng.]),
    ([193], [Đặt vị trí và kích thước của ô điện áp ngưỡng theo pixel.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 193)
  #raw(
    "            app.DienApNguong.Value = 0.7;\n            app.DienApNguong.Limits = [0 Inf];\n            app.DienApNguong.FontName = 'Times New Roman';\n            app.DienApNguong.FontSize = 15;\n\n            app.NhanLambda = uilabel(app.TrangMOS);\n            app.NhanLambda.Position = [23 329 118 24];\n            app.NhanLambda.Text = 'λ (V⁻¹)';\n            app.NhanLambda.FontName = 'Times New Roman';\n            app.NhanLambda.FontSize = 15;\n\n            app.Lambda = uieditfield(app.TrangMOS, 'numeric');\n            app.Lambda.Position = [144 329 86 24];\n            app.Lambda.Value = 0.02;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([194], [Đặt giá trị ban đầu của điện áp ngưỡng là 0.7.]),
    ([195], [Giới hạn điện áp ngưỡng về miền không âm.]),
    ([196], [Đặt phông Times New Roman cho ô điện áp ngưỡng.]),
    ([197], [Đặt cỡ chữ của ô điện áp ngưỡng.]),
    ([199], [Tạo nhãn hệ số λ.]),
    ([200], [Đặt vị trí và kích thước của nhãn hệ số λ theo pixel.]),
    ([201], [Hiển thị nhãn “λ (V⁻¹)”.]),
    ([202], [Đặt phông Times New Roman cho nhãn hệ số λ.]),
    ([203], [Đặt cỡ chữ của nhãn hệ số λ.]),
    ([205], [Tạo ô hệ số λ.]),
    ([206], [Đặt vị trí và kích thước của ô hệ số λ theo pixel.]),
    ([207], [Đặt giá trị ban đầu của hệ số λ là 0.02.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 207)
  #raw(
    "            app.Lambda.Limits = [0 Inf];\n            app.Lambda.FontName = 'Times New Roman';\n            app.Lambda.FontSize = 15;\n\n            app.NhanChieuRong = uilabel(app.TrangMOS);\n            app.NhanChieuRong.Position = [23 284 118 24];\n            app.NhanChieuRong.Text = 'W (µm)';\n            app.NhanChieuRong.FontName = 'Times New Roman';\n            app.NhanChieuRong.FontSize = 15;\n\n            app.ChieuRong = uieditfield(app.TrangMOS, 'numeric');\n            app.ChieuRong.Position = [144 284 86 24];\n            app.ChieuRong.Value = 180;\n            app.ChieuRong.Limits = [0 Inf];",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([208], [Giới hạn hệ số λ về miền không âm.]),
    ([209], [Đặt phông Times New Roman cho ô hệ số λ.]),
    ([210], [Đặt cỡ chữ của ô hệ số λ.]),
    ([212], [Tạo nhãn chiều rộng W.]),
    ([213], [Đặt vị trí và kích thước của nhãn chiều rộng W theo pixel.]),
    ([214], [Hiển thị nhãn “W (µm)”.]),
    ([215], [Đặt phông Times New Roman cho nhãn chiều rộng W.]),
    ([216], [Đặt cỡ chữ của nhãn chiều rộng W.]),
    ([218], [Tạo ô chiều rộng W.]),
    ([219], [Đặt vị trí và kích thước của ô chiều rộng W theo pixel.]),
    ([220], [Đặt giá trị ban đầu của chiều rộng W là 180.]),
    ([221], [Giới hạn chiều rộng W về miền không âm.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 221)
  #raw(
    "            app.ChieuRong.LowerLimitInclusive = 'off';\n            app.ChieuRong.FontName = 'Times New Roman';\n            app.ChieuRong.FontSize = 15;\n\n            app.NhanChieuDai = uilabel(app.TrangMOS);\n            app.NhanChieuDai.Position = [23 239 118 24];\n            app.NhanChieuDai.Text = 'L (µm)';\n            app.NhanChieuDai.FontName = 'Times New Roman';\n            app.NhanChieuDai.FontSize = 15;\n\n            app.ChieuDai = uieditfield(app.TrangMOS, 'numeric');\n            app.ChieuDai.Position = [144 239 86 24];\n            app.ChieuDai.Value = 90;\n            app.ChieuDai.Limits = [0 Inf];",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([222], [Yêu cầu chiều rộng W dương.]),
    ([223], [Đặt phông Times New Roman cho ô chiều rộng W.]),
    ([224], [Đặt cỡ chữ của ô chiều rộng W.]),
    ([226], [Tạo nhãn chiều dài L.]),
    ([227], [Đặt vị trí và kích thước của nhãn chiều dài L theo pixel.]),
    ([228], [Hiển thị nhãn “L (µm)”.]),
    ([229], [Đặt phông Times New Roman cho nhãn chiều dài L.]),
    ([230], [Đặt cỡ chữ của nhãn chiều dài L.]),
    ([232], [Tạo ô chiều dài L.]),
    ([233], [Đặt vị trí và kích thước của ô chiều dài L theo pixel.]),
    ([234], [Đặt giá trị ban đầu của chiều dài L là 90.]),
    ([235], [Giới hạn chiều dài L về miền không âm.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 235)
  #raw(
    "            app.ChieuDai.LowerLimitInclusive = 'off';\n            app.ChieuDai.FontName = 'Times New Roman';\n            app.ChieuDai.FontSize = 15;\n\n            app.NutMOS = uibutton(app.TrangMOS, 'push');\n            app.NutMOS.Position = [23 185 207 34];\n            app.NutMOS.Text = 'Vẽ đặc tuyến';\n            app.NutMOS.FontName = 'Times New Roman';\n            app.NutMOS.FontSize = 15;\n            app.NutMOS.ButtonPushedFcn = createCallbackFcn(app, @MosPushed, true);\n\n            app.TrucMOS = uiaxes(app.TrangMOS);\n            app.TrucMOS.Position = [242 52 651 420];\n            app.TrucMOS.FontName = 'Times New Roman';",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([236], [Yêu cầu chiều dài L dương.]),
    ([237], [Đặt phông Times New Roman cho ô chiều dài L.]),
    ([238], [Đặt cỡ chữ của ô chiều dài L.]),
    ([240], [Tạo nút vẽ đặc tuyến.]),
    ([241], [Đặt vị trí và kích thước của nút vẽ đặc tuyến theo pixel.]),
    ([242], [Đặt nhãn hiển thị của nút vẽ đặc tuyến.]),
    ([243], [Đặt phông Times New Roman cho nút vẽ đặc tuyến.]),
    ([244], [Đặt cỡ chữ của nút vẽ đặc tuyến.]),
    ([245], [Nối nút với thủ tục tính và vẽ đặc tuyến MOSFET.]),
    ([247], [Tạo trục đặc tuyến MOSFET.]),
    ([248], [Đặt vị trí và kích thước của trục đặc tuyến MOSFET theo pixel.]),
    ([249], [Đặt phông Times New Roman cho trục đặc tuyến MOSFET.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 249)
  #raw(
    "            app.TrucMOS.FontSize = 15;\n\n            app.NhanLoai = uilabel(app.TrangSong);\n            app.NhanLoai.Position = [57 340 110 23];\n            app.NhanLoai.Text = 'Dạng sóng';\n            app.NhanLoai.FontName = 'Times New Roman';\n            app.NhanLoai.FontSize = 15;\n\n            app.LoaiSong = uiknob(app.TrangSong, 'discrete');\n            app.LoaiSong.Position = [67 380 62 62];\n            app.LoaiSong.Items = {'Sin','Tam giác','Vuông','Răng cưa'};\n            app.LoaiSong.Value = 'Sin';\n            app.LoaiSong.FontName = 'Times New Roman';\n            app.LoaiSong.FontSize = 14;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([250], [Đặt cỡ chữ của trục đặc tuyến MOSFET.]),
    ([252], [Tạo nhãn núm loại sóng.]),
    ([253], [Đặt vị trí và kích thước của nhãn núm loại sóng theo pixel.]),
    ([254], [Hiển thị nhãn “Dạng sóng”.]),
    ([255], [Đặt phông Times New Roman cho nhãn núm loại sóng.]),
    ([256], [Đặt cỡ chữ của nhãn núm loại sóng.]),
    ([258], [Tạo núm chọn dạng sóng.]),
    ([259], [Đặt vị trí và kích thước của núm chọn dạng sóng theo pixel.]),
    ([260], [Khai báo bốn dạng sóng có thể chọn trên núm.]),
    ([261], [Chọn dạng sin khi ứng dụng mở.]),
    ([262], [Đặt phông Times New Roman cho núm chọn dạng sóng.]),
    ([263], [Đặt cỡ chữ của núm chọn dạng sóng.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 263)
  #raw(
    "            app.LoaiSong.ValueChangedFcn = createCallbackFcn(app, @SongChanged, true);\n\n            app.NhanBienDo = uilabel(app.TrangSong);\n            app.NhanBienDo.Position = [298 340 110 23];\n            app.NhanBienDo.Text = 'Biên độ (V)';\n            app.NhanBienDo.FontName = 'Times New Roman';\n            app.NhanBienDo.FontSize = 15;\n\n            app.BienDo = uiknob(app.TrangSong, 'continuous');\n            app.BienDo.Position = [310 384 60 60];\n            app.BienDo.Limits = [0 5];\n            app.BienDo.Value = 2;\n            app.BienDo.FontName = 'Times New Roman';\n            app.BienDo.FontSize = 14;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([264], [Vẽ lại khi người dùng chọn dạng sóng khác.]),
    ([266], [Tạo nhãn núm biên độ.]),
    ([267], [Đặt vị trí và kích thước của nhãn núm biên độ theo pixel.]),
    ([268], [Hiển thị nhãn “Biên độ (V)”.]),
    ([269], [Đặt phông Times New Roman cho nhãn núm biên độ.]),
    ([270], [Đặt cỡ chữ của nhãn núm biên độ.]),
    ([272], [Tạo núm biên độ.]),
    ([273], [Đặt vị trí và kích thước của núm biên độ theo pixel.]),
    ([274], [Giới hạn núm biên độ trong khoảng từ 0 đến 5.]),
    ([275], [Đặt giá trị ban đầu của núm biên độ là 2.]),
    ([276], [Đặt phông Times New Roman cho núm biên độ.]),
    ([277], [Đặt cỡ chữ của núm biên độ.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 277)
  #raw(
    "            app.BienDo.ValueChangedFcn = createCallbackFcn(app, @SongChanged, true);\n\n            app.NhanTanSo = uilabel(app.TrangSong);\n            app.NhanTanSo.Position = [530 340 105 23];\n            app.NhanTanSo.Text = 'Tần số';\n            app.NhanTanSo.FontName = 'Times New Roman';\n            app.NhanTanSo.FontSize = 15;\n\n            app.TanSo = uiknob(app.TrangSong, 'continuous');\n            app.TanSo.Position = [531 384 60 60];\n            app.TanSo.Limits = [0 100];\n            app.TanSo.Value = 4;\n            app.TanSo.FontName = 'Times New Roman';\n            app.TanSo.FontSize = 14;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([278], [Vẽ lại dạng sóng khi thay đổi núm biên độ.]),
    ([280], [Tạo nhãn núm tần số.]),
    ([281], [Đặt vị trí và kích thước của nhãn núm tần số theo pixel.]),
    ([282], [Hiển thị nhãn “Tần số”.]),
    ([283], [Đặt phông Times New Roman cho nhãn núm tần số.]),
    ([284], [Đặt cỡ chữ của nhãn núm tần số.]),
    ([286], [Tạo núm tần số.]),
    ([287], [Đặt vị trí và kích thước của núm tần số theo pixel.]),
    ([288], [Giới hạn núm tần số trong khoảng từ 0 đến 100.]),
    ([289], [Đặt giá trị ban đầu của núm tần số là 4.]),
    ([290], [Đặt phông Times New Roman cho núm tần số.]),
    ([291], [Đặt cỡ chữ của núm tần số.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 291)
  #raw(
    "            app.TanSo.ValueChangedFcn = createCallbackFcn(app, @SongChanged, true);\n\n            app.NhanDonVi = uilabel(app.TrangSong);\n            app.NhanDonVi.Position = [750 340 120 23];\n            app.NhanDonVi.Text = 'Đơn vị tần số';\n            app.NhanDonVi.FontName = 'Times New Roman';\n            app.NhanDonVi.FontSize = 15;\n\n            app.DonVi = uiswitch(app.TrangSong, 'slider');\n            app.DonVi.Position = [766 403 48 24];\n            app.DonVi.Items = {'Hz','kHz'};\n            app.DonVi.Value = 'Hz';\n            app.DonVi.FontName = 'Times New Roman';\n            app.DonVi.FontSize = 14;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([292], [Vẽ lại dạng sóng khi thay đổi núm tần số.]),
    ([294], [Tạo nhãn công tắc đơn vị.]),
    ([295], [Đặt vị trí và kích thước của nhãn công tắc đơn vị theo pixel.]),
    ([296], [Hiển thị nhãn “Đơn vị tần số”.]),
    ([297], [Đặt phông Times New Roman cho nhãn công tắc đơn vị.]),
    ([298], [Đặt cỡ chữ của nhãn công tắc đơn vị.]),
    ([300], [Tạo công tắc đơn vị tần số.]),
    ([301], [Đặt vị trí và kích thước của công tắc đơn vị tần số theo pixel.]),
    ([302], [Cho phép chọn héc hoặc kilôhéc.]),
    ([303], [Dùng héc khi mới mở ứng dụng.]),
    ([304], [Đặt phông Times New Roman cho công tắc đơn vị tần số.]),
    ([305], [Đặt cỡ chữ của công tắc đơn vị tần số.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 305)
  #raw(
    "            app.DonVi.ValueChangedFcn = createCallbackFcn(app, @SongChanged, true);\n\n            app.NhanThoiGian = uilabel(app.TrangSong);\n            app.NhanThoiGian.Position = [53 116 120 23];\n            app.NhanThoiGian.Text = 'Thời gian (s)';\n            app.NhanThoiGian.FontName = 'Times New Roman';\n            app.NhanThoiGian.FontSize = 15;\n\n            app.ThoiGian = uiknob(app.TrangSong, 'continuous');\n            app.ThoiGian.Position = [72 167 60 60];\n            app.ThoiGian.Limits = [0 10];\n            app.ThoiGian.Value = 1;\n            app.ThoiGian.FontName = 'Times New Roman';\n            app.ThoiGian.FontSize = 14;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([306], [Vẽ lại sau khi đổi đơn vị tần số.]),
    ([308], [Tạo nhãn núm thời gian.]),
    ([309], [Đặt vị trí và kích thước của nhãn núm thời gian theo pixel.]),
    ([310], [Hiển thị nhãn “Thời gian (s)”.]),
    ([311], [Đặt phông Times New Roman cho nhãn núm thời gian.]),
    ([312], [Đặt cỡ chữ của nhãn núm thời gian.]),
    ([314], [Tạo núm thời gian.]),
    ([315], [Đặt vị trí và kích thước của núm thời gian theo pixel.]),
    ([316], [Giới hạn núm thời gian trong khoảng từ 0 đến 10.]),
    ([317], [Đặt giá trị ban đầu của núm thời gian là 1.]),
    ([318], [Đặt phông Times New Roman cho núm thời gian.]),
    ([319], [Đặt cỡ chữ của núm thời gian.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 319)
  #raw(
    "            app.ThoiGian.ValueChangedFcn = createCallbackFcn(app, @SongChanged, true);\n\n            app.TrucSong = uiaxes(app.TrangSong);\n            app.TrucSong.Position = [220 41 670 290];\n            app.TrucSong.FontName = 'Times New Roman';\n            app.TrucSong.FontSize = 15;\n\n            app.TrucChiTiet = uiaxes(app.TrangSong);\n            app.TrucChiTiet.Position = [220 28 670 125];\n            app.TrucChiTiet.FontName = 'Times New Roman';\n            app.TrucChiTiet.FontSize = 15;\n            app.TrucChiTiet.Visible = 'off';\n\n            app.KetQuaSong = uilabel(app.TrangSong);",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([320], [Vẽ lại dạng sóng khi thay đổi núm thời gian.]),
    ([322], [Tạo trục chính của máy tạo sóng.]),
    (
      [323],
      [Đặt vị trí và kích thước của trục chính của máy tạo sóng theo pixel.],
    ),
    ([324], [Đặt phông Times New Roman cho trục chính của máy tạo sóng.]),
    ([325], [Đặt cỡ chữ của trục chính của máy tạo sóng.]),
    ([327], [Tạo trục xem chi tiết tám chu kỳ đầu.]),
    (
      [328],
      [Đặt vị trí và kích thước của trục xem chi tiết tám chu kỳ đầu theo pixel.],
    ),
    ([329], [Đặt phông Times New Roman cho trục xem chi tiết tám chu kỳ đầu.]),
    ([330], [Đặt cỡ chữ của trục xem chi tiết tám chu kỳ đầu.]),
    ([331], [Ẩn trục phụ cho tới khi cần phóng to các chu kỳ đầu.]),
    ([333], [Tạo ô thông số của đồ thị dạng sóng.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 333)
  #raw(
    "            app.KetQuaSong.Position = [23 9 870 25];\n            app.KetQuaSong.Text = '';\n            app.KetQuaSong.FontName = 'Times New Roman';\n            app.KetQuaSong.FontSize = 15;\n\n            app.UIFigure.Visible = 'on';\n        end\n    end\n\n    methods (Access = public)\n        function app = ThucHanhAppDesigner9B\n            createComponents(app);\n            registerApp(app, app.UIFigure);\n            runStartupFcn(app, @startupFcn);",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    (
      [334],
      [Đặt vị trí và kích thước của ô thông số của đồ thị dạng sóng theo pixel.],
    ),
    ([335], [Hiển thị nhãn “”.]),
    ([336], [Đặt phông Times New Roman cho ô thông số của đồ thị dạng sóng.]),
    ([337], [Đặt cỡ chữ của ô thông số của đồ thị dạng sóng.]),
    ([339], [Hiện cửa sổ sau khi bố trí xong các đối tượng.]),
    ([340], [Kết thúc hàm tạo giao diện.]),
    ([341], [Kết thúc phần phương thức dựng giao diện.]),
    ([343], [Mở phần phương thức tạo và đóng ứng dụng.]),
    ([344], [Khai báo hàm tạo ứng dụng.]),
    ([345], [Tạo cửa sổ, các thẻ, điều khiển và trục vẽ.]),
    ([346], [Đăng ký ứng dụng với cửa sổ chính.]),
    ([347], [Thực hiện các lệnh vẽ ban đầu.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 347)
  #raw(
    "            if nargout == 0\n                clear app\n            end\n        end\n        function delete(app)\n            delete(app.UIFigure);\n        end\n    end\nend",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([348], [Nhận biết cách mở ứng dụng không lấy đối tượng về biến.]),
    ([349], [Bỏ biến cục bộ khi người dùng chạy trực tiếp.]),
    ([350], [Kết thúc kiểm tra số đối số đầu ra.]),
    ([351], [Kết thúc phương thức tạo ứng dụng.]),
    ([352], [Khai báo phương thức dọn cửa sổ khi đóng ứng dụng.]),
    ([353], [Xóa cửa sổ và các đối tượng giao diện con.]),
    ([354], [Kết thúc phương thức xóa ứng dụng.]),
    ([355], [Kết thúc phần phương thức công khai.]),
    ([356], [Kết thúc định nghĩa lớp ứng dụng.]),
  ))
]

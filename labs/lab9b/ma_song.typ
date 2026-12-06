#import "../style_lab5_8.typ": giaithich
#import "@preview/codly:1.3.0": codly-offset
=== Hàm `DangSong9B`

#block(breakable: false)[
  #codly-offset(offset: 0)
  #raw(
    "function [t, y, hienThiChiTiet] = DangSong9B(dang, f, a, tVe)\narguments\n    dang (1,1) string {mustBeMember(dang, [\"Sin\", \"Tam giác\", \"Vuông\", \"Răng cưa\"])}\n    f (1,1) double {mustBeInRange(f, 0, 100000)}\n    a (1,1) double {mustBeInRange(a, 0, 5)}\n    tVe (1,1) double {mustBeInRange(tVe, 0, 10)}\nend\nhienThiChiTiet = f*tVe > 200;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([1], [Khai báo hàm nhận dạng sóng, tần số, biên độ và khoảng quan sát.]),
    ([2], [Mở khối kiểm tra đối số.]),
    ([3], [Chỉ nhận tên của bốn dạng sóng trên giao diện.]),
    ([4], [Giới hạn tần số thực theo Hz, từ 0 đến 100 kHz.]),
    ([5], [Giới hạn biên độ theo vôn từ 0 đến 5.]),
    ([6], [Giới hạn thời gian theo giây từ 0 đến 10.]),
    ([7], [Kết thúc phần khai báo đối số.]),
    ([8], [Chọn chế độ xem chi tiết nếu toàn khoảng có trên 200 chu kỳ.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 8)
  #raw(
    "tCuoi = tVe;\nif hienThiChiTiet\n    tCuoi = 8/f;\nend\nif tCuoi == 0\n    t = 0;\nelse\n    n = ceil(max(200, 48*f)*tCuoi);",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([9], [Mặc định tính đến hết thời gian do người dùng đặt.]),
    ([10], [Xét trường hợp cần hiện thêm đồ thị chi tiết.]),
    ([11], [Lấy thời điểm kết thúc của tám chu kỳ đầu.]),
    ([12], [Kết thúc nhánh chọn thời gian tính mẫu.]),
    ([13], [Xét trường hợp độ dài đoạn vẽ bằng 0.]),
    ([14], [Tạo một mẫu duy nhất ở thời điểm 0.]),
    ([15], [Xét nhánh thời gian vẽ dương.]),
    ([16], [Chọn số khoảng để đạt tốc độ mẫu mục tiêu và làm tròn lên.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 16)
  #raw(
    "    t = linspace(0, tCuoi, n + 1);\nend\nphi = 2*pi*f*t;\nswitch dang\n    case \"Sin\"\n        y = a*sin(phi);\n    case \"Tam giác\"\n        y = a*sawtooth(phi, 0.5);",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([17], [Tạo lưới đều gồm hai đầu mút và đủ số khoảng.]),
    ([18], [Kết thúc phần tạo lưới thời gian.]),
    ([19], [Tính pha tương ứng với từng mốc thời gian.]),
    ([20], [Chọn hàm tạo sóng theo điều khiển loại sóng.]),
    ([21], [Xử lý lựa chọn dạng sin.]),
    ([22], [Tính từng mẫu sin và nhân với biên độ.]),
    ([23], [Xử lý lựa chọn dạng tam giác.]),
    ([24], [Đặt đỉnh ở giữa chu kỳ bằng tham số 0.5 rồi nhân với biên độ.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 24)
  #raw(
    "    case \"Vuông\"\n        y = a*square(phi);\n    case \"Răng cưa\"\n        y = a*sawtooth(phi);\nend\nend",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([25], [Xử lý lựa chọn dạng vuông.]),
    ([26], [Tính sóng vuông với hệ số lấp đầy mặc định 50%.]),
    ([27], [Xử lý lựa chọn dạng răng cưa.]),
    (
      [28],
      [Tính răng cưa tăng tuyến tính trong mỗi chu kỳ rồi nhân với biên độ.],
    ),
    ([29], [Kết thúc lựa chọn hàm dạng sóng.]),
    ([30], [Kết thúc hàm lấy mẫu.]),
  ))
]

=== Hàm `VeDangSong9B`

#block(breakable: false)[
  #codly-offset(offset: 0)
  #raw(
    "function VeDangSong9B(app)\nf = app.TanSo.Value;\nif strcmp(app.DonVi.Value, 'kHz')\n    f = 1000*f;\nend\na = app.BienDo.Value;\ntVe = app.ThoiGian.Value;\ndang = app.LoaiSong.Value;",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([1], [Khai báo hàm chung cho các sự kiện của máy tạo dạng sóng.]),
    ([2], [Đọc số chỉ hiện tại ở núm tần số.]),
    ([3], [Kiểm tra đơn vị trên công tắc.]),
    ([4], [Đổi tần số từ kHz sang Hz.]),
    ([5], [Kết thúc bước kiểm tra công tắc.]),
    ([6], [Đọc biên độ theo vôn.]),
    ([7], [Đọc thời gian vẽ theo giây.]),
    ([8], [Đọc tên dạng sóng đang được chọn.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 8)
  #raw(
    "[t, y, chiTiet] = DangSong9B(dang, f, a, tVe);\nax = app.TrucSong;\naxChiTiet = app.TrucChiTiet;\nif chiTiet\n    ax.Position = [220 183 670 148];\n    cla(ax);\n    thoiGian = [0 tVe tVe 0];\n    bien = [-a -a a a];",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([9], [Gọi hàm tạo mẫu để nhận dữ liệu vẽ và chế độ trình bày.]),
    ([10], [Lấy đối tượng trục chính.]),
    ([11], [Lấy đối tượng trục dùng để xem chi tiết.]),
    ([12], [Xét chế độ nhiều chu kỳ.]),
    ([13], [Bố trí lại trục chính ở nửa trên của vùng đồ thị.]),
    ([14], [Xóa đường hoặc vùng màu cũ khỏi trục chính.]),
    ([15], [Lập tọa độ ngang của bốn đỉnh hình chữ nhật giới hạn.]),
    ([16], [Lập tọa độ đứng tương ứng với hai mức biên.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 16)
  #raw(
    "    patch(ax, thoiGian, bien, [0.78 0.87 0.96]);\n    xlim(ax, [0 tVe]);\n    ylim(ax, 1.15*max(0.1,a)*[-1 1]);\n    grid(ax, 'on');\n    title(ax, 'Giới hạn biên độ trên toàn khoảng');\n    xlabel(ax, 'Thời gian (s)');\n    ylabel(ax, 'Biên độ (V)');\n    veMau(axChiTiet, t, y, a, 'Tám chu kỳ đầu');",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([17], [Tô vùng giới hạn hiển thị trên trục chính.]),
    ([18], [Giữ toàn bộ thời gian do người dùng đặt ở trục trên.]),
    ([19], [Giãn giới hạn tung độ và giữ độ rộng hữu hạn khi biên độ bằng 0.]),
    ([20], [Bật lưới trên đồ thị toàn khoảng.]),
    ([21], [Đặt tiêu đề mô tả vùng đang vẽ.]),
    ([22], [Ghi đơn vị thời gian của trục hoành.]),
    ([23], [Ghi đơn vị biên độ của trục tung.]),
    ([24], [Vẽ các mẫu thật của tám chu kỳ đầu trên trục dưới.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 24)
  #raw(
    "    axChiTiet.Visible = 'on';\nelse\n    cla(axChiTiet);\n    axChiTiet.Visible = 'off';\n    ax.Position = [220 41 670 290];\n    veMau(ax, t, y, a, 'Dạng sóng');\nend\napp.KetQuaSong.Text = sprintf('%s, f = %.6g Hz, A = %.3g V, t = %.3g s', ...",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([25], [Hiện trục dưới sau khi vẽ dữ liệu.]),
    ([26], [Xử lý nhánh đủ chỗ để vẽ dạng sóng trên toàn khoảng.]),
    ([27], [Xóa dữ liệu đã vẽ ở chế độ chi tiết trước đó.]),
    ([28], [Ẩn trục dưới.]),
    ([29], [Khôi phục chiều cao của trục chính.]),
    ([30], [Vẽ dữ liệu đầy đủ trên trục chính.]),
    ([31], [Kết thúc lựa chọn chế độ trình bày.]),
    ([32], [Định dạng thông số để hiển thị dưới đồ thị.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 32)
  #raw(
    "    dang, f, a, tVe);\nend\n\nfunction veMau(ax, t, y, a, ten)\nif isscalar(t)\n    plot(ax, t, y, 'o', 'MarkerFaceColor', [0.06 0.32 0.57]);\n    xlim(ax, 'auto');\nelse",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    (
      [33],
      [Truyền loại sóng, tần số theo Hz, biên độ và thời gian vào dòng thông số.],
    ),
    ([34], [Kết thúc hàm xử lý vẽ.]),
    ([36], [Khai báo hàm cục bộ để vẽ mẫu trên một trục được truyền vào.]),
    ([37], [Kiểm tra dữ liệu chỉ có một mốc thời gian.]),
    ([38], [Vẽ một điểm tròn để nhìn thấy mẫu duy nhất.]),
    ([39], [Cho MATLAB tự đặt khoảng trục hoành quanh điểm.]),
    ([40], [Xử lý nhánh có nhiều mốc thời gian.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 40)
  #raw(
    "    plot(ax, t, y, 'LineWidth', 1.4, 'Color', [0.06 0.32 0.57]);\n    xlim(ax, [0 t(end)]);\nend\nylim(ax, 1.15*max(0.1,a)*[-1 1]);\ngrid(ax, 'on');\ntitle(ax, ten);\nxlabel(ax, 'Thời gian (s)');\nylabel(ax, 'Biên độ (V)');",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([41], [Vẽ đường nối các mẫu theo thứ tự thời gian.]),
    ([42], [Cố định miền trục hoành từ 0 đến mẫu cuối.]),
    ([43], [Kết thúc lựa chọn cách thể hiện mẫu.]),
    ([44], [Đặt biên độ giới hạn đối xứng quanh 0 V.]),
    ([45], [Bật đường lưới trên trục được truyền vào.]),
    ([46], [Dùng tiêu đề truyền từ hàm gọi.]),
    ([47], [Ghi đơn vị thời gian của trục hoành.]),
    ([48], [Ghi đơn vị biên độ của trục tung.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 48)
  #raw("end", lang: "matlab", block: true)
  #v(0.2em)
  #giaithich((
    ([49], [Kết thúc hàm vẽ dữ liệu mẫu.]),
  ))
]

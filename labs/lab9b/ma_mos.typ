#import "../style_lab5_8.typ": giaithich
#import "@preview/codly:1.3.0": codly-offset
=== Hàm `DongMOSFET9B`

#block(breakable: false)[
  #codly-offset(offset: 0)
  #raw(
    "function [vds, vgs, ids, baoHoa] = DongMOSFET9B(muCox, vt, lambda, w, l)\narguments\n    muCox (1,1) double {mustBeFinite, mustBePositive}\n    vt (1,1) double {mustBeFinite, mustBeNonnegative}\n    lambda (1,1) double {mustBeFinite, mustBeNonnegative}\n    w (1,1) double {mustBeFinite, mustBePositive}\n    l (1,1) double {mustBeFinite, mustBePositive}\nend",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([1], [Khai báo hàm trả lưới điện áp, dòng máng và mặt nạ miền bão hòa.]),
    ([2], [Mở khối kiểm tra năm tham số đầu vào.]),
    ([3], [Yêu cầu hệ số μₙCₒₓ là một số hữu hạn dương.]),
    ([4], [Yêu cầu điện áp ngưỡng là một số hữu hạn không âm.]),
    ([5], [Yêu cầu hệ số λ là một số hữu hạn không âm.]),
    ([6], [Yêu cầu chiều rộng kênh là một số hữu hạn dương.]),
    ([7], [Yêu cầu chiều dài kênh là một số hữu hạn dương.]),
    ([8], [Kết thúc phần khai báo đối số.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 8)
  #raw(
    "vds = 0:0.1:5;\nvgs = [0.5 2 3.5 4.5];\nk = muCox * (w/l);\nids = zeros(numel(vgs), numel(vds));\nbaoHoa = false(size(ids));\nfor j = 1:numel(vgs)\n    vuotNguong = vgs(j) - vt;\n    if vuotNguong <= 0",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([9], [Tạo 51 giá trị điện áp máng–nguồn theo đúng bước của đề.]),
    ([10], [Gán bốn điện áp cổng–nguồn được chỉ định.]),
    ([11], [Tính hệ số K. Hai kích thước hình học cùng được tính bằng µm.]),
    ([12], [Cấp phát ma trận dòng. Mỗi hàng ứng với một điện áp cổng.]),
    ([13], [Cấp phát mặt nạ bão hòa, ban đầu mọi phần tử đều sai.]),
    ([14], [Duyệt bốn hàng, lần lượt theo điện áp cổng.]),
    ([15], [Tính điện áp vượt ngưỡng của hàng hiện tại.]),
    ([16], [Xét điều kiện ngưng dẫn trước hai điều kiện còn lại.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 16)
  #raw(
    "        continue\n    end\n    dungSai = 8*eps(max(vds(end), vuotNguong));\n    tuyenTinh = vds - vuotNguong <= dungSai;\n    baoHoa(j,:) = ~tuyenTinh;\n    v = vds(tuyenTinh);\n    ids(j,tuyenTinh) = k*(vuotNguong*v - v.^2/2).*(1 + lambda*v);\n    v = vds(baoHoa(j,:));",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([17], [Giữ dòng bằng 0 và chuyển sang hàng kế tiếp.]),
    ([18], [Kết thúc nhánh ngưng dẫn.]),
    (
      [19],
      [Ước lượng độ chênh nhỏ do biểu diễn số thực tại ranh giới hai miền.],
    ),
    ([20], [Chọn mẫu tuyến tính, kể cả mẫu bằng điện áp vượt ngưỡng.]),
    ([21], [Đánh dấu các cột còn lại của hàng dẫn là mẫu bão hòa.]),
    ([22], [Lấy các điện áp máng thuộc miền tuyến tính.]),
    ([23], [Tính dòng tuyến tính tại từng mẫu theo công thức đã thay K.]),
    ([24], [Lấy các điện áp máng thuộc miền bão hòa.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 24)
  #raw(
    "    ids(j,baoHoa(j,:)) = k*vuotNguong^2*(1 + lambda*v);\nend\nend",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([25], [Tính dòng bão hòa theo công thức in trong giáo trình.]),
    ([26], [Kết thúc vòng lặp theo điện áp cổng.]),
    ([27], [Kết thúc hàm tính đặc tuyến.]),
  ))
]

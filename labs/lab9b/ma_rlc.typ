#import "../style_lab5_8.typ": giaithich
#import "@preview/codly:1.3.0": codly-offset
=== Hàm `TongTro9B`

#block(breakable: false)[
  #codly-offset(offset: 0)
  #raw(
    "function [omega, z] = TongTro9B(r, l, cMicro)\narguments\n    r (1,1) double {mustBeFinite, mustBeNonnegative}\n    l (1,1) double {mustBeFinite, mustBeNonnegative}\n    cMicro (1,1) double {mustBeFinite, mustBePositive}\nend\nc = cMicro * 1e-6;\nomega = linspace(0, 2*pi, 361);",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    (
      [1],
      [Khai báo hàm nhận ba tham số mạch và trả lưới tần số góc, tổng trở phức.],
    ),
    ([2], [Mở khối kiểm tra đối số đầu vào.]),
    ([3], [Yêu cầu điện trở là một số hữu hạn không âm.]),
    ([4], [Yêu cầu điện cảm là một số hữu hạn không âm.]),
    ([5], [Yêu cầu điện dung theo microfarad là một số hữu hạn dương.]),
    ([6], [Kết thúc phần khai báo đối số.]),
    ([7], [Đổi điện dung từ microfarad sang farad.]),
    ([8], [Tạo 361 nút từ 0 đến 2π, tương ứng 360 khoảng đều.]),
  ))
]

#block(breakable: false)[
  #codly-offset(offset: 8)
  #raw(
    "omega = omega(2:end);\nz = r + 1i*omega*l + 1./(1i*omega*c);\nend",
    lang: "matlab",
    block: true,
  )
  #v(0.2em)
  #giaithich((
    ([9], [Bỏ mẫu tại 0 vì công thức có phép chia cho tần số góc.]),
    (
      [10],
      [Tính ba số hạng của tổng trở, với phép chia từng phần tử cho trở kháng tụ.],
    ),
    ([11], [Kết thúc hàm tính tổng trở.]),
  ))
]

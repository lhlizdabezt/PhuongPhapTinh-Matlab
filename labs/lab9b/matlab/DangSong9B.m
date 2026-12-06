function [t, y, hienThiChiTiet] = DangSong9B(dang, f, a, tVe)
arguments
    dang (1,1) string {mustBeMember(dang, ["Sin", "Tam giác", "Vuông", "Răng cưa"])}
    f (1,1) double {mustBeInRange(f, 0, 100000)}
    a (1,1) double {mustBeInRange(a, 0, 5)}
    tVe (1,1) double {mustBeInRange(tVe, 0, 10)}
end
hienThiChiTiet = f*tVe > 200;
tCuoi = tVe;
if hienThiChiTiet
    tCuoi = 8/f;
end
if tCuoi == 0
    t = 0;
else
    n = ceil(max(200, 48*f)*tCuoi);
    t = linspace(0, tCuoi, n + 1);
end
phi = 2*pi*f*t;
switch dang
    case "Sin"
        y = a*sin(phi);
    case "Tam giác"
        y = a*sawtooth(phi, 0.5);
    case "Vuông"
        y = a*square(phi);
    case "Răng cưa"
        y = a*sawtooth(phi);
end
end

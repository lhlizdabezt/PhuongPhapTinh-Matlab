function [vds, vgs, ids, baoHoa] = DongMOSFET9B(muCox, vt, lambda, w, l)
arguments
    muCox (1,1) double {mustBeFinite, mustBePositive}
    vt (1,1) double {mustBeFinite, mustBeNonnegative}
    lambda (1,1) double {mustBeFinite, mustBeNonnegative}
    w (1,1) double {mustBeFinite, mustBePositive}
    l (1,1) double {mustBeFinite, mustBePositive}
end
vds = 0:0.1:5;
vgs = [0.5 2 3.5 4.5];
k = muCox * (w/l);
ids = zeros(numel(vgs), numel(vds));
baoHoa = false(size(ids));
for j = 1:numel(vgs)
    vuotNguong = vgs(j) - vt;
    if vuotNguong <= 0
        continue
    end
    dungSai = 8*eps(max(vds(end), vuotNguong));
    tuyenTinh = vds - vuotNguong <= dungSai;
    baoHoa(j,:) = ~tuyenTinh;
    v = vds(tuyenTinh);
    ids(j,tuyenTinh) = k*(vuotNguong*v - v.^2/2).*(1 + lambda*v);
    v = vds(baoHoa(j,:));
    ids(j,baoHoa(j,:)) = k*vuotNguong^2*(1 + lambda*v);
end
end

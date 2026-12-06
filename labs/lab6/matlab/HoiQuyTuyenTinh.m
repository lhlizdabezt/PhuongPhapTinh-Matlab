function [a1,a0,r2] = HoiQuyTuyenTinh(x,y)
n = numel(x);
assert(n >= 2 && numel(y) == n,'Dữ liệu không hợp lệ.');
sumx = 0; sumy = 0; sumxy = 0; sumx2 = 0;
for i = 1:n
    sumx = sumx+x(i);
    sumy = sumy+y(i);
    sumxy = sumxy+x(i)*y(i);
    sumx2 = sumx2+x(i)^2;
end
D = n*sumx2-sumx^2;
assert(D > 0,'Hoành độ phải có ít nhất hai giá trị khác nhau.');
xm = sumx/n; ym = sumy/n;
a1 = (n*sumxy-sumx*sumy)/D;
a0 = ym-a1*xm;
st = 0; sr = 0;
for i = 1:n
    st = st+(y(i)-ym)^2;
    sr = sr+(y(i)-a0-a1*x(i))^2;
end
if st == 0
    r2 = NaN;
else
    r2 = (st-sr)/st;
end
end

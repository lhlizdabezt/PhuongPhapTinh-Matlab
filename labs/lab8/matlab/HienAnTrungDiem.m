function [x,y] = HienAnTrungDiem(fxy,xdau,xcuoi,y0,N)
assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
h = (xcuoi-xdau)/N;
x = linspace(xdau,xcuoi,N+1);
y = zeros(size(x)); y(1) = y0;
for i = 1:N
    ym = y(i)+h*fxy(x(i),y(i))/2;
    y(i+1) = y(i)+h*fxy(x(i)+h/2,ym);
end
end

function [x,y] = Ole(fxy,xdau,xcuoi,y0,N)
assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
h = (xcuoi-xdau)/N;
x = linspace(xdau,xcuoi,N+1);
y = zeros(size(x)); y(1) = y0;
for i = 1:N
    y(i+1) = y(i)+h*fxy(x(i),y(i));
end
end

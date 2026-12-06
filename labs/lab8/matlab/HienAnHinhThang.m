function [x,y] = HienAnHinhThang(fxy,xdau,xcuoi,y0,N,e)
assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
assert(isscalar(e) && e > 0,'Ngưỡng dừng phải dương.');
h = (xcuoi-xdau)/N;
x = linspace(xdau,xcuoi,N+1);
y = zeros(size(x)); y(1) = y0;
for i = 1:N
    slope = fxy(x(i),y(i));
    z = y(i)+h*slope;
    converged = false;
    for m = 1:10000
        c = z;
        z = y(i)+h*(slope+fxy(x(i+1),c))/2;
        if abs(z-c) <= e
            converged = true;
            break;
        end
    end
    assert(converged,'Lặp hiệu chỉnh chưa hội tụ.');
    y(i+1) = z;
end
end

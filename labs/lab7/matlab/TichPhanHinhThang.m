function y = TichPhanHinhThang(fx,a,b,N)
assert(isscalar(N) && N >= 1 && N == fix(N),'N phải là số nguyên dương.');
h = (b-a)/N;
tong = fx(a)+fx(b);
for i = 1:N-1
    tong = tong+2*fx(a+i*h);
end
y = h*tong/2;
end

function y = TichPhanSimpson(fx,a,b,N)
assert(isscalar(N) && N >= 2 && N == fix(N) && mod(N,2) == 0,...
    'N phải là số nguyên dương chẵn.');
h = (b-a)/N;
tong = fx(a)+fx(b);
for i = 1:N-1
    if mod(i,2) == 1
        tong = tong+4*fx(a+i*h);
    else
        tong = tong+2*fx(a+i*h);
    end
end
y = h*tong/3;
end

function S = run_all_lab5()
xa = [0.1 0.2 0.3 0.4];
ya = [0.09983 0.19867 0.29552 0.38942];
x = [0.14 0.46];
S.lagrange = Lagrange(xa,ya,x);
S.d = DividedDifference(xa,ya);
S.newton = NewtonInterpolation(xa,ya,x);
S.exact = sin(x);
S.error = S.lagrange-S.exact;
S.relative = abs(S.error./S.exact)*100;
pL = DaThucLagrange(xa,ya);
pN = DaThucNewton(xa,ya);
assert(isAlways(pL == pN),'Hai đa thức không trùng nhau.');
assert(max(abs(Lagrange(xa,ya,xa)-ya)) < 1e-12);
S.polynomial = char(pL);
disp(table(x',S.lagrange',S.newton',S.exact',S.error'));
disp(pL);
xx = linspace(0.1,0.46,400);
VeDoThi({xa,xx,xx},{ya,Lagrange(xa,ya,xx),sin(xx)},...
    {'ko','b-','r--'},{'Dữ liệu','Lagrange và Newton','Hàm sin'},'lab5_noisuy.png');
end

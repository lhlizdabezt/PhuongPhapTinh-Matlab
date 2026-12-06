function S = run_all_lab7()
x = [0.1 0.3 0.5 0.7 0.9];
y = [0.1002 0.3047 0.5236 0.7754 1.1198];
h = 0.2; x0 = 0.5;
S.central = (y(4)-y(2))/(2*h);
[p,dp,S.lagrange] = DaoHamLagrange(x,y,x0);
S.exactDerivative = 1/sqrt(1-x0^2);
S.derivativeErrors = [S.central S.lagrange]-S.exactDerivative;
S.p = char(p); S.dp = char(dp);
fx = @(t) t.^3.*sin(t);
S.trapezoid = TichPhanHinhThang(fx,0,1,10);
S.simpson = TichPhanSimpson(fx,0,1,10);
S.simpson20 = TichPhanSimpson(fx,0,1,20);
S.quad = quad(fx,0,1,1e-12);
S.quadErrors = [S.trapezoid S.simpson]-S.quad;
S.nodes = 0:0.1:1; S.values = fx(S.nodes);
disp(p); disp(dp); disp(S);
xx = linspace(0.1,0.9,400);
pp = double(subs(p,'t',xx));
VeDoThi({x,xx,xx},{y,pp,asin(xx)},{'ko','b-','r--'},...
    {'Dữ liệu','Đa thức Lagrange','Hàm arcsin'},'lab7_dathuc.png');
xx = linspace(0,1,400);
VeDoThi({xx,S.nodes},{fx(xx),S.values},{'b-','ko'},...
    {'Hàm dưới dấu tích phân','Nút chia'},'lab7_tichphan.png');
end

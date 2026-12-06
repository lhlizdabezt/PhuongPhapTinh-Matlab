function S = bai2_luythua()
x = [2.5 3.5 5 6 7.5 10 12.5 15 17.5 20];
y = [13 11 8.5 8.2 7 6.2 5.2 4.8 4.6 4.3];
assert(all(x > 0) && all(y > 0),'Logarit cần dữ liệu dương.');
X = log10(x); Y = log10(y);
[S.A1,S.A0,S.r2log] = HoiQuyTuyenTinh(X,Y);
S.a = 10^S.A0; S.b = S.A1;
S.at9 = S.a*9^S.b;
S.predicted = S.a*x.^S.b;
S.Sr = sum((y-S.predicted).^2);
S.St = sum((y-mean(y)).^2);
S.r2original = (S.St-S.Sr)/S.St;
disp(table(x',y',X',Y',S.predicted'));
xx = linspace(min(x),max(x),400);
VeDoThi({x,xx},{y,S.a*xx.^S.b},{'ko','b-'},...
    {'Dữ liệu đo','Hồi quy lũy thừa'},'lab6_luythua.png');
XX = linspace(min(X),max(X),400);
VeDoThi({X,XX},{Y,S.A0+S.A1*XX},{'ko','b-'},...
    {'Dữ liệu logarit','Đường thẳng hồi quy'},'lab6_logarit.png','log10(x)','log10(y)');
end

function S = bai1_tuyentinh()
x = 1:9;
y = [1 1.5 2 3 4 5 8 10 13];
[S.a1,S.a0,S.r2] = HoiQuyTuyenTinh(x,y);
S.predicted = S.a0+S.a1*x;
S.residual = y-S.predicted;
S.Sr = sum(S.residual.^2);
S.St = sum((y-mean(y)).^2);
disp(table(x',y',S.predicted',S.residual'));
xx = linspace(1,9,400);
VeDoThi({x,xx},{y,S.a0+S.a1*xx},{'ko','b-'},...
    {'Dữ liệu đo','Hồi quy tuyến tính'},'lab6_tuyentinh.png');
end

function S = run_all_lab8()
fxy = @(x,y) (1-x).*y;
[x,yE] = Ole(fxy,0,5,1,25);
[~,yH] = HienAnHinhThang(fxy,0,5,1,25,0.001);
[~,yM] = HienAnTrungDiem(fxy,0,5,1,25);
[~,yR] = RK(fxy,0,5,1,25);
S.x = x; S.Y = [yE; yH; yM; yR]';
S.exact = exp(x-x.^2/2)';
S.error = S.Y-S.exact;
S.maxAbs = max(abs(S.error),[],1);
S.endAbs = abs(S.error(end,:));
names = {'Ơ-le','Hiện ẩn hình thang','Trung điểm','Runge–Kutta bậc 4'};
files = {'lab8_ole.png','lab8_hinhthang.png','lab8_trungdiem.png','lab8_rk.png'};
xx = linspace(0,5,600); yy = exp(xx-xx.^2/2);
for k = 1:4
    VeDoThi({xx,x},{yy,S.Y(:,k)'},{'k-','bo-'},...
        {'Nghiệm chính xác',names{k}},files{k});
end
VeDoThi({xx,x,x,x,x},{yy,yE,yH,yM,yR},...
    {'k-','r--','b-.','g:','m-'},...
    [{'Nghiệm chính xác'},names],'lab8_sosanh.png');
disp(table(x',S.Y(:,1),S.Y(:,2),S.Y(:,3),S.Y(:,4),S.exact));
disp(S.maxAbs); disp(S.endAbs);
end

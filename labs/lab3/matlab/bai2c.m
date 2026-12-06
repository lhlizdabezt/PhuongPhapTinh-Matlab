clear; clc; close all;
syms x;
fx = x^2-sin(sym(pi)*x);
khoang = [-0.5 0.5; -0.05 0.5];
saiso = 5e-5;
for k = 1:2
    a = khoang(k,1); b = khoang(k,2);
    [r1,n1] = chiadoi(fx,a,b,saiso);
    [r2,n2] = daycung(fx,a,b,saiso);
    [r3,n3] = tieptuyen(fx,a,b,saiso);
    fprintf('Khoảng [%g, %g]\n',a,b);
    disp([r1,n1; r2,n2; r3,n3]);
end
t = -0.5:0.001:0.5;
f = matlabFunction(fx);
figure(1); plot(t,f(t),'b-'); grid on; hold on;
plot([-0.5 0.5],[0 0],'k-'); plot(0,0,'ro');
xlabel('x'); ylabel('g(x)');
title('Đồ thị hàm số ở ý c');
legend('g(x)','Trục hoành','Nghiệm tại gốc tọa độ','Location','northeast');
print(gcf,'lab3_bai2c.png','-dpng','-r180');

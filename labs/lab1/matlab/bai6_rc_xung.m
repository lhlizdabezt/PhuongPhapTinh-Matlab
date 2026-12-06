clear; clc; close all;
Vs = 5; C = 10e-6;
T = 1; t = 0:0.01:T;
R = [2500,10000];
Vo = zeros(2,length(t));
nap = (t <= T/2);
xa = (t > T/2);
for k = 1:2
    tau = R(k)*C;
    Vm = Vs*(1-exp(-(T/2)/tau));
    Vo(k,nap) = Vs*(1-exp(-t(nap)/tau));
    Vo(k,xa) = Vm*exp(-(t(xa)-T/2)/tau);
end
figure(1);
plot(t,Vo(1,:),'b-*',t,Vo(2,:),'r-+');
grid on;
xlabel('Thời gian t (s)'); ylabel('Điện áp ra (V)');
title('Đáp ứng RC trong chu kỳ đầu');
legend('R = 2,5 kΩ','R = 10 kΩ');
axis([0 1 0 5.5]);
print(gcf,'lab1_bai6.png','-dpng','-r180');

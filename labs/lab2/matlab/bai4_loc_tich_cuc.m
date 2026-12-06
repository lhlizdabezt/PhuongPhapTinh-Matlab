clear; clc; close all;
R = 10e3; C = 100e-9;
Gain(R,C);
w = 0:0.01:pi;
G = abs(1./(1+1i*w*R*C));
disp([w(1),G(1);w(end),G(end)]);
print(gcf,'lab2_bai4.png','-dpng','-r180');

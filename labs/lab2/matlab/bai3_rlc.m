clear; clc; close all;
R = 100; L = 4; C = 1e-6;
[Zeq,magZ,w] = impedanceRLC(R,L,C);
disp([w(2),magZ(2);w(end),magZ(end)]);
print(gcf,'lab2_bai3.png','-dpng','-r180');

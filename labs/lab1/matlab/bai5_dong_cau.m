clear; clc; close all;
A = [40,-10,-30; -10,30,-5; -30,-5,65];
E = [10;0;0];
Iv = A\E;
I = Iv(3)-Iv(2);
disp(Iv);
disp(I);
disp(A*Iv-E);

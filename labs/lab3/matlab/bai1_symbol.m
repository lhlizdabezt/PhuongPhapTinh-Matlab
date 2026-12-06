clear; clc; close all;
syms x;
fx = x^2-2*sin(x)+sym(1)/2;
fxi = matlabFunction(fx);
gia_tri = fxi(2);
fprintf('f(2) = %.12f\n',gia_tri);

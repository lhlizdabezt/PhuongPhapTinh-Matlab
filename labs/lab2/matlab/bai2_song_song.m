clear; clc; close all;
R1 = [10 20 15 16 5];
R2 = [80 200 400 50 250 300];
req1 = equivRP(R1);
req2 = equivRP(R2);
disp([req1;req2]);

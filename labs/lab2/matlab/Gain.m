function Gain(R,C)
    w = 0:0.01:pi;
    H = 1./(1+1i*w*R*C);
    G = abs(H);
    figure(1);
    plot(w,G,'b-'); grid on;
    set(gca,'YTick',[0.999995 0.999997 0.999999 1]);
    set(gca,'YTickLabel',{'0,999995','0,999997','0,999999','1'});
    xlabel('Tần số góc ω (rad/s)');
    ylabel('Biên độ tỷ số điện áp');
    title('Đáp ứng biên độ mạch lọc tích cực');
end

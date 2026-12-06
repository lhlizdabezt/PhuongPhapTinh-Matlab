function [Zeq,magZ,w] = impedanceRLC(R,L,C)
    w = 0:0.01:pi;
    Zeq = zeros(size(w));
    Zeq(1) = Inf;
    wp = w(2:end);
    Zeq(2:end) = R+1i*wp*L+1./(1i*wp*C);
    magZ = abs(Zeq);
    figure(1);
    plot(wp,magZ(2:end),'b-'); grid on;
    xlabel('Tần số góc ω (rad/s)');
    ylabel('Biên độ tổng trở (Ω)');
    title('Biên độ tổng trở mạch RLC nối tiếp');
end

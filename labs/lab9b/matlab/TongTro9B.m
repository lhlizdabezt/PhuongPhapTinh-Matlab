function [omega, z] = TongTro9B(r, l, cMicro)
arguments
    r (1,1) double {mustBeFinite, mustBeNonnegative}
    l (1,1) double {mustBeFinite, mustBeNonnegative}
    cMicro (1,1) double {mustBeFinite, mustBePositive}
end
c = cMicro * 1e-6;
omega = linspace(0, 2*pi, 361);
omega = omega(2:end);
z = r + 1i*omega*l + 1./(1i*omega*c);
end

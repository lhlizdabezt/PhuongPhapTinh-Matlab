function [c, n] = chiadoi(fx, a, b, saiso)
arguments
    fx (1,1) function_handle
    a (1,1) double {mustBeReal, mustBeFinite}
    b (1,1) double {mustBeReal, mustBeFinite}
    saiso (1,1) double {mustBeFinite, mustBePositive}
end
if a >= b || ~isfinite(b-a)
    error('chiadoi:Khoang', 'Cần a < b và độ rộng hữu hạn.')
end
fa = fx(a);
fb = fx(b);
validateattributes(fa, {'numeric'}, {'scalar', 'real', 'finite'})
validateattributes(fb, {'numeric'}, {'scalar', 'real', 'finite'})
n = 0;
if fa == 0
    c = a;
    return
elseif fb == 0
    c = b;
    return
elseif sign(fa) == sign(fb)
    error('chiadoi:Dau', 'Hai đầu khoảng phải trái dấu.')
end
c = a + (b-a)/2;
while b-a >= saiso
    c = a + (b-a)/2;
    if c == a || c == b
        error('chiadoi:DoChinhXac', 'Không thể tiếp tục chia đôi.')
    end
    fc = fx(c);
    validateattributes(fc, {'numeric'}, {'scalar', 'real', 'finite'})
    n = n + 1;
    if fc == 0
        return
    elseif sign(fc) ~= sign(fa)
        b = c;
    else
        a = c;
        fa = fc;
    end
end
end

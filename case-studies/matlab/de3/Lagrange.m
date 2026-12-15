function result = Lagrange(xa, ya, x)
arguments
    xa double {mustBeReal, mustBeFinite}
    ya double {mustBeReal, mustBeFinite}
    x (1,1) double {mustBeReal, mustBeFinite}
end
n = numel(xa);
if ~isvector(xa) || ~isvector(ya) || n ~= numel(ya)
    error('Lagrange:KichThuoc', 'Cần hai vectơ dữ liệu cùng độ dài.')
end
if numel(unique(xa)) ~= n
    error('Lagrange:MocTrung', 'Các hoành độ mốc phải phân biệt.')
end
result = 0;
for i = 1:n
    term = ya(i);
    for j = 1:n
        if i ~= j
            term = term*(x-xa(j))/(xa(i)-xa(j));
        end
    end
    result = result + term;
end
end

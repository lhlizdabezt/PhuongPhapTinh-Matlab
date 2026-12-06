function d = DividedDifference(xa,ya)
n = numel(xa);
assert(n > 0 && numel(ya) == n,'Dữ liệu không hợp lệ.');
assert(numel(unique(xa)) == n,'Các nút phải phân biệt.');
d = ya;
for i = 1:n
    for j = 1:i-1
        d(i) = (d(j)-d(i))/(xa(j)-xa(i));
    end
end
end

function result = Lagrange(xa,ya,x)
n = numel(xa);
assert(n > 0 && numel(ya) == n,'Dữ liệu không hợp lệ.');
assert(numel(unique(xa)) == n,'Các nút phải phân biệt.');
result = zeros(size(x));
for i = 1:n
    product = ya(i)*ones(size(x));
    for j = 1:n
        if i ~= j
            product = product.*(x-xa(j))/(xa(i)-xa(j));
        end
    end
    result = result+product;
end
end

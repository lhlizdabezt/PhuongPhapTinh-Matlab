function x = LUgiai(L,U,b)
[n,m] = size(L);
if n == 0 || n ~= m || ~isequal(size(U),[n n]) || numel(b) ~= n
    error('Kích thước L, U và b không phù hợp.');
end
b = b(:); d = zeros(n,1); x = zeros(n,1);
for k = 1:n
    if L(k,k) == 0, error('Đường chéo L bằng 0.'); end
    tong = b(k);
    for j = 1:k-1
        tong = tong-L(k,j)*d(j);
    end
    d(k) = tong/L(k,k);
end
for k = n:-1:1
    if U(k,k) == 0, error('Đường chéo U bằng 0.'); end
    tong = d(k);
    for j = k+1:n
        tong = tong-U(k,j)*x(j);
    end
    x(k) = tong/U(k,k);
end
end

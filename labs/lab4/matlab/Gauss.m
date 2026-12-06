function x = Gauss(A,b)
[n,m] = size(A);
if n == 0 || n ~= m || numel(b) ~= n
    error('Kích thước A và b không phù hợp.');
end
b = b(:);
for k = 1:n-1
    if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
    for i = k+1:n
        lambda = A(i,k)/A(k,k);
        for j = k+1:n
            A(i,j) = A(i,j)-lambda*A(k,j);
        end
        b(i) = b(i)-lambda*b(k);
        A(i,k) = 0;
    end
end
x = zeros(n,1);
for k = n:-1:1
    if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
    tong = b(k);
    for j = k+1:n
        tong = tong-A(k,j)*x(j);
    end
    x(k) = tong/A(k,k);
end
end

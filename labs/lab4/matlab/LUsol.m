function x = LUsol(A,b)
[n,m] = size(A);
if n == 0 || n ~= m || numel(b) ~= n
    error('Kích thước A và b không phù hợp.');
end
b = b(:);
for k = 2:n
    b(k) = b(k)-A(k,1:k-1)*b(1:k-1);
end
if A(n,n) == 0, error('Phần tử trụ bằng 0.'); end
b(n) = b(n)/A(n,n);
for k = n-1:-1:1
    if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
    b(k) = (b(k)-A(k,k+1:n)*b(k+1:n))/A(k,k);
end
x = b;
end

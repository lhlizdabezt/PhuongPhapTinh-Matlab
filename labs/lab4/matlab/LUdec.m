function A = LUdec(A)
[n,m] = size(A);
if n == 0 || n ~= m, error('A phải là ma trận vuông.'); end
for k = 1:n-1
    if A(k,k) == 0, error('Phần tử trụ bằng 0.'); end
    for i = k+1:n
        if A(i,k) ~= 0
            lambda = A(i,k)/A(k,k);
            A(i,k+1:n) = A(i,k+1:n)-lambda*A(k,k+1:n);
            A(i,k) = lambda;
        end
    end
end
if A(n,n) == 0, error('Phần tử trụ cuối bằng 0.'); end
end

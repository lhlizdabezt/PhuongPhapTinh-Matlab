function x = Gauss(A, b)
arguments
    A (:,:) double {mustBeReal, mustBeFinite}
    b double {mustBeReal, mustBeFinite}
end
n = size(A, 1);
if n == 0 || size(A, 2) ~= n || ~isvector(b) || numel(b) ~= n
    error('Gauss:KichThuoc', 'Cần ma trận vuông và vectơ vế phải phù hợp.')
end
b = b(:);
for k = 1:n-1
    if A(k,k) == 0
        error('Gauss:PhanTuTru', 'Phần tử trụ bằng 0 tại hàng %d.', k)
    end
    for i = k+1:n
        lambda = A(i,k)/A(k,k);
        for j = k+1:n
            A(i,j) = A(i,j) - lambda*A(k,j);
        end
        A(i,k) = 0;
        b(i) = b(i) - lambda*b(k);
    end
end
x = zeros(n, 1);
for k = n:-1:1
    if A(k,k) == 0
        error('Gauss:PhanTuTru', 'Phần tử trụ bằng 0 tại hàng %d.', k)
    end
    s = b(k);
    for j = k+1:n
        s = s - A(k,j)*x(j);
    end
    x(k) = s/A(k,k);
end
end

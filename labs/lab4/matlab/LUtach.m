function [L,U] = LUtach(A)
[n,m] = size(A);
if n == 0 || n ~= m, error('A phải là ma trận vuông.'); end
L = eye(n); U = zeros(n);
for k = 1:n
    for j = k:n
        tong = 0;
        for s = 1:k-1
            tong = tong+L(k,s)*U(s,j);
        end
        U(k,j) = A(k,j)-tong;
    end
    if U(k,k) == 0, error('Phần tử trụ bằng 0.'); end
    for i = k+1:n
        tong = 0;
        for s = 1:k-1
            tong = tong+L(i,s)*U(s,k);
        end
        L(i,k) = (A(i,k)-tong)/U(k,k);
    end
end
end

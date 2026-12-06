function result = NewtonForm(xa,da,x)
n = numel(da);
assert(n > 0 && numel(xa) == n,'Dữ liệu không hợp lệ.');
result = da(n)*ones(size(x));
for i = n-1:-1:1
    result = result.*(x-xa(i))+da(i);
end
end

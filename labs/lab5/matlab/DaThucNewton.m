function p = DaThucNewton(xa,ya)
syms t;
xs = sym(xa,'r'); ys = sym(ya,'r');
d = DividedDifference(xs,ys);
p = d(end);
for i = numel(d)-1:-1:1
    p = p*(t-xs(i))+d(i);
end
p = expand(p);
end

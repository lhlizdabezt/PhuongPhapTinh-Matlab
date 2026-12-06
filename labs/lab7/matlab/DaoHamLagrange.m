function [p,dp,value] = DaoHamLagrange(xa,ya,x0)
syms t;
xs = sym(xa,'r'); ys = sym(ya,'r');
p = sym(0);
for i = 1:numel(xs)
    q = ys(i);
    for j = 1:numel(xs)
        if i ~= j
            q = q*(t-xs(j))/(xs(i)-xs(j));
        end
    end
    p = p+q;
end
p = expand(p);
dp = diff(p,t);
value = double(subs(dp,t,sym(x0,'r')));
end

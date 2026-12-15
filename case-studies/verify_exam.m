function verify_exam(root)
if nargin == 0
    root = fullfile(fileparts(mfilename('fullpath')), 'matlab');
end
examPaths = arrayfun(@(n) fullfile(root, sprintf('de%d', n)), 1:6, ...
    'UniformOutput', false);
addpath(examPaths{:});
removeExamPaths = onCleanup(@() rmpath(examPaths{:}));
fprintf('MATLAB %s (%s)\n', version, version('-release'));

[c, n] = chiadoi(@(x) x.^3-x-1, 1, 2, 0.001);
assert(c == 1.3251953125 && n == 10);
[v, n] = chiadoi(@(u) 1e-12*(exp(u/0.026)-1)-(5-u)/1000, .1, 1, 1e-4);
assert(abs(v - 0.577410888671875) < 1e-15 && n == 14);

A = [4 -1 0; -1 4 -1; 0 -1 4]; b = [5; 5; 10];
x = Gauss(A, b);
assert(norm(x - [15; 20; 25]/8, inf) < 1e-14 && norm(A*x-b, inf) < 1e-14);
G = [30 -20 -10; -20 29 -5; -10 -5 15]/200; j = [5;0;2];
v = Gauss(G, j);
assert(norm(v - [2830/7; 350; 2890/7], inf) < 1e-12 && norm(G*v-j, inf) < 1e-12);

p = Lagrange([.1 .2 .3 .4], [.09983 .19867 .29552 .38942], .14);
assert(abs(p - .13954336) < 1e-14);
p = Lagrange(0:3, [0 1.81 3.29 4.51], 1.5);
assert(abs(p - 2.586875) < 1e-14);

[a0, a1] = HoiQuiTuyenTinh(1:5, [.2 .7 3.4 4.8 5.6]);
assert(norm([a0 a1 a0+2.5*a1] - [-1.53 1.49 2.195], inf) < 1e-13);
[a0, a1] = HoiQuiTuyenTinh((10:10:50)', 104:4:120);
assert(norm([a0 a1 a0+25*a1] - [100 .4 110], inf) < 1e-13);

q = TichPhanHinhThang(@(u) u.^3.*sin(u), 0, 1, 10);
assert(abs(q - .1796515768914938) < 1e-14);
q = TichPhanHinhThang(@(u) 78.48*(1-exp(-u/8)), 0, 8, 20);
assert(abs(q - 230.8867504208356) < 1e-12);

[x, y] = RK(@(u,z) (1-u)*z, 0, 3, 1, 15);
assert(numel(x) == 16 && x(end) == 3 && y(1) == 1);
assert(abs(y(end) - .223168589228972) < 1e-13);
assert(max(abs(y-exp(x-x.^2/2))) < 5e-5);
[t, v] = RK(@(~,z) (5-z)/.1, 0, .5, 0, 50);
assert(numel(t) == 51 && t(end) == .5 && v(1) == 0 && all(diff(v) > 0));
assert(abs(v(end) - 4.966310112416225) < 1e-13);
fprintf('REFERENCE_CASES=12 PASS\n');

[c, n] = chiadoi(@(u) u-1, 1, 2, 1e-3);
assert(c == 1 && n == 0);
[c, n] = chiadoi(@(u) u-2, 1, 2, 1e-3);
assert(c == 2 && n == 0);
[c, n] = chiadoi(@(u) u-1.5, 1, 2, 1e-3);
assert(c == 1.5 && n == 1);
[c, n] = chiadoi(@(u) u-1.5, 1, 2, 1.01);
assert(c == 1.5 && n == 0);
assert(abs(Gauss(4, 2) - .5) < eps);
assert(Lagrange([0 1 2]', [1 6 9], 1) == 6);
assert(abs(TichPhanHinhThang(@(u) 2*u+1, 1, 3, 1) - 10) < 1e-14);
assert(abs(TichPhanHinhThang(@(u) 2*u+1, 3, 1, 8) + 10) < 1e-14);
[x, y] = RK(@(~,~) 2, 0, 3, 1, 3);
assert(isequal(x, 0:3) && isequal(y, [1 3 5 7]));
assertError(@() chiadoi(@(u) u^2+1, -1, 1, .01), 'chiadoi:Dau');
assertError(@() Gauss([0 1;1 0], [1; 2]), 'Gauss:PhanTuTru');
assertError(@() Lagrange([0 0], [1 2], .5), 'Lagrange:MocTrung');
assertError(@() HoiQuiTuyenTinh([2 2], [1 2]), 'HoiQui:MauSo');
assertError(@() TichPhanHinhThang(@sin, 0, 1, 1.5));
assertError(@() RK(@(~,y) y, 0, 1, 1, 0));
fprintf('EDGE_CASES=15 PASS\n');
clear removeExamPaths

scripts = {'ChayDe1', 'ChayDe2', 'ChayDe3', 'De4', 'De5', 'De6'};
for k = 1:numel(scripts)
    fprintf('\n--- %s ---\n', scripts{k});
    evalcOutput = runExamScript(examPaths{k}, scripts{k});
    assert(strlength(strtrim(evalcOutput)) > 10);
    if k == 6
        lines = splitlines(string(evalcOutput));
        lines = lines(contains(lines, "Câu"));
        fprintf('%s\n', lines);
    else
        fprintf('%s', evalcOutput);
    end
end
fprintf('\nSCRIPT_CASES=6 PASS\n');
end

function output = runExamScript(folder, script)
output = evalc('run(fullfile(folder, [script ''.m'']));');
end

function assertError(test, identifier)
try
    test();
catch err
    assert(nargin == 1 || strcmp(err.identifier, identifier), err.message);
    return
end
error('verify_exam:ExpectedError', 'The function did not raise the expected error.');
end

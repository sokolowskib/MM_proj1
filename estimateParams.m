function [Gm, z0] = estimateParams(t, meas)
% t: kolumna N chwil pomiarów, meas: tabela N x 6 zaszumionych położeń x1 y1 x2 y2 x3 y3.

[acc, vel0] = fitParabolas(t, meas);
Gm = massesFromAccelerations(meas, acc);
z0 = [meas(1, :)'; vel0'];

opts = optimoptions('lsqnonlin', 'Display', 'off');
theta = lsqnonlin(@(theta) residuals(theta, t, meas), [Gm; z0], [], [], opts);
Gm = theta(1:3);
z0 = theta(4:15);
end

% funkcja, która na podstawie sąsiadujących pomiarów położenia estymuje
% odpowiednią parabolę (funckję położenia) 
% pasująca do tych pomiarów, a następnie różniczkuje
% ją podwójnie, estymując przyspieszenie
function [acc, vel0] = fitParabolas(t, meas)
N = numel(t);
acc  = zeros(N, 6);
vel0 = zeros(1, 6);

for i = 1:N
    first = max(1, i - 2);
    last  = min(N, i + 2);
    window = first:last;

    for j = 1:6
        % przesunięcie czasu do zera daje prędkość wprost jako p(2)
        p = polyfit(t(window) - t(i), meas(window, j), 2);
        acc(i, j) = 2 * p(1);
        if i == 1
            vel0(j) = p(2);
        end
    end
end
end

% A = [6 * N; 3], b = [6 * N; 1], funkcja szuka A\b = Gm, gdzie Gm to
% wektor szacowanych mas [Gm1; Gm2; Gm3]. A przedstawia wspolczynniki
% rownania ax_n lub ay_n = a * Gm1 + b * Gm2 + c * Gm3. Konwencja to:
% [ax1; ay1; ax2; ay2; ax3; ay3] * N momentów; 
function Gm = massesFromAccelerations(meas, acc)
N = size(meas, 1);
A = zeros(6*N, 3);
b = zeros(6*N, 1);

row = 0;
for i = 1:N
    x  = meas(i, 1:2:5);
    y  = meas(i, 2:2:6);
    ax = acc(i, 1:2:5);
    ay = acc(i, 2:2:6);

    for n = 1:3
        rowX = row + 1;
        rowY = row + 2;
        b(rowX) = ax(n);
        b(rowY) = ay(n);

        for k = 1:3
            if k == n
                continue
            end
            r = sqrt((x(k) - x(n))^2 + (y(k) - y(n))^2);
            A(rowX, k) = (x(k) - x(n)) / r^3;
            A(rowY, k) = (y(k) - y(n)) / r^3;
        end

        row = row + 2;
    end
end

Gm = A \ b;
end

% funkcja błedu dla lsqonlin;
function res = residuals(theta, t, meas)
Gm = theta(1:3);
z0 = theta(4:15);

opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
[~, z] = ode89(@(tt, z) threeBodyRhs(tt, z, Gm), t, z0, opts);

res = z(:, 1:6) - meas;
res = res(:);
end

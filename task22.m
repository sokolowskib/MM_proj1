% Punkt 2.2: porównanie ode45, ode89, ode113 z rozwiązaniem analitycznym po okręgu.

Gm = 1;
R = 1;
omega = sqrt(Gm / (sqrt(3) * R^3));
T = 3 * 2*pi/omega;

z0 = circularOrbit(0, R, Gm)';

% Refine = 1, bo ode45 domyślnie dokłada punkty między krokami i zawyżyłby liczbę kroków.
opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10, 'Refine', 1);

solvers = {@ode45, @ode89, @ode113};
names   = {'ode45', 'ode89', 'ode113'};
rhs = @(t, z) threeBodyRhs(t, z, [Gm; Gm; Gm]);

figure; hold on; grid on;
for i = 1:3
    tic;
    [t, z] = solvers{i}(rhs, [0 T], z0, opts);
    elapsed = toc;

    zExact = circularOrbit(t, R, Gm);

    err1 = sqrt((z(:,1) - zExact(:,1)).^2 + (z(:,2) - zExact(:,2)).^2);ebie
    err2 = sqrt((z(:,3) - zExact(:,3)).^2 + (z(:,4) - zExact(:,4)).^2);
    err3 = sqrt((z(:,5) - zExact(:,5)).^2 + (z(:,6) - zExact(:,6)).^2);
    err  = max([err1 err2 err3], [], 2);

    plot(t, err, 'DisplayName', names{i});
    fprintf('%-7s kroki: %6d   czas: %.3f s   blad koncowy: %.2e\n', ...
            names{i}, numel(t) - 1, elapsed, err(end));
end
set(gca, 'YScale', 'log');
xlabel('t'); ylabel('max blad polozenia'); legend;

figure; hold on; grid on; axis equal;
plot(z(:,1), z(:,2));
plot(z(:,3), z(:,4));
plot(z(:,5), z(:,6));
title('Trajektorie (ode113)');

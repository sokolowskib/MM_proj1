% Punkt 2.3: estymacja mas i trajektorii z zaszumionych pomiarów.

%% Etap 1: pomiary i estymacja

name  = 'V.1.A';
sigma = 1e-3;
N     = 100;
t     = linspace(0, 2, N)';
rng(1);

[GmTrue, z0True] = initialConditions(name);
opts = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);
[~, zTrue] = ode89(@(t, z) threeBodyRhs(t, z, GmTrue), t, z0True, opts);

meas = zTrue(:, 1:6) + sigma * randn(N, 6);

[GmEst, z0Est] = estimateParams(t, meas);

fprintf('prawdziwe Gm:   %.4f %.4f %.4f\n', GmTrue);
fprintf('estymowane Gm:  %.4f %.4f %.4f\n', GmEst);

%% Etap 2: predykcja

tPred = linspace(0, 20, 2000)';
[~, zTruePred] = ode89(@(t, z) threeBodyRhs(t, z, GmTrue), tPred, z0True, opts);
[~, zEstPred]  = ode89(@(t, z) threeBodyRhs(t, z, GmEst),  tPred, z0Est,  opts);

err = positionError(zEstPred, zTruePred);

figure; hold on; grid on; axis equal;
plot(zTruePred(:,1), zTruePred(:,2), 'r--', 'DisplayName', 'ciało 1 prawdziwe');
plot(zTruePred(:,3), zTruePred(:,4), 'g--', 'DisplayName', 'ciało 2 prawdziwe');
plot(zTruePred(:,5), zTruePred(:,6), 'b--', 'DisplayName', 'ciało 3 prawdziwe');
plot(zEstPred(:,1), zEstPred(:,2), 'r-', 'DisplayName', 'ciało 1 przewidziane');
plot(zEstPred(:,3), zEstPred(:,4), 'g-', 'DisplayName', 'ciało 2 przewidziane');
plot(zEstPred(:,5), zEstPred(:,6), 'b-', 'DisplayName', 'ciało 3 przewidziane');
xlabel('x'); ylabel('y'); legend;
title('Trajektorie: prawdziwe przerywane, przewidziane ciągłe');

figure; grid on;
semilogy(tPred, err);
xline(2, '--', 'koniec pomiarów');
xlabel('t'); ylabel('\epsilon(t)');

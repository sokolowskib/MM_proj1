function [Gm, z0] = initialConditions(name)
% name: 'lagrange', 'pythagorean' albo nazwa orbity z orbits.csv.
% Gm = [G*m1; G*m2; G*m3], z0 = [x1 y1 x2 y2 x3 y3 vx1 vy1 vx2 vy2 vx3 vy3]'

switch name
    case 'lagrange'
        Gm = [1; 1; 1];
        z0 = circularOrbit(0, 1, 1)';

    case 'pythagorean'
        Gm = [3; 4; 5];
        z0 = [1; 3; -2; -1; 1; -1; 0; 0; 0; 0; 0; 0];

    otherwise
        % orbity w orbits.csv są liczone dla G = 1 i równych mas m = 1
        orbits = readtable('orbits.csv', 'Delimiter', ';');
        row = strcmp(orbits.name, name);
        assert(any(row), 'Nie ma orbity "%s" w orbits.csv', name);
        Gm = [1; 1; 1];
        z0 = orbits{row, 2:13}';
end
end

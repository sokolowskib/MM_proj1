function z = circularOrbit(t, R, Gm)
% Rozwiązanie analityczne z PDF (wzory 2-4), działa tylko przy równych masach, Gm = G*m.
% Wiersz = chwila z t, kolumny jak w stanie: x1 y1 x2 y2 x3 y3 vx1 vy1 vx2 vy2 vx3 vy3.

t = t(:);
omega = sqrt(Gm / (sqrt(3) * R^3));

phase1 = omega * t;
phase2 = omega * t + 2*pi/3;
phase3 = omega * t + 4*pi/3;

x1 = R * cos(phase1);   y1 = R * sin(phase1);
x2 = R * cos(phase2);   y2 = R * sin(phase2);
x3 = R * cos(phase3);   y3 = R * sin(phase3);

vx1 = -R * omega * sin(phase1);   vy1 = R * omega * cos(phase1);
vx2 = -R * omega * sin(phase2);   vy2 = R * omega * cos(phase2);
vx3 = -R * omega * sin(phase3);   vy3 = R * omega * cos(phase3);

z = [x1 y1 x2 y2 x3 y3 vx1 vy1 vx2 vy2 vx3 vy3];
end

function dzdt = threeBodyRhs(~, z, Gm)
% z  = [x1 y1 x2 y2 x3 y3 vx1 vy1 vx2 vy2 vx3 vy3]'
% Gm = [G*m1 G*m2 G*m3]'

x  = z(1:2:5);
y  = z(2:2:6);
vx = z(7:2:11);
vy = z(8:2:12);

ax = zeros(3, 1);
ay = zeros(3, 1);
for n = 1:3
    for k = 1:3
        if k == n
            continue
        end
        r = sqrt((x(k) - x(n))^2 + (y(k) - y(n))^2);
        ax(n) = ax(n) + Gm(k) * (x(k) - x(n)) / r^3;
        ay(n) = ay(n) + Gm(k) * (y(k) - y(n)) / r^3;
    end
end

dzdt = zeros(12, 1);
dzdt(1:2:5)  = vx;
dzdt(2:2:6)  = vy;
dzdt(7:2:11) = ax;
dzdt(8:2:12) = ay;
end

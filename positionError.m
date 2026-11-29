function err = positionError(z, zRef)
% eps(t): w każdej chwili odległość najgorzej policzonego ciała od zRef.

err1 = sqrt((z(:,1) - zRef(:,1)).^2 + (z(:,2) - zRef(:,2)).^2);
err2 = sqrt((z(:,3) - zRef(:,3)).^2 + (z(:,4) - zRef(:,4)).^2);
err3 = sqrt((z(:,5) - zRef(:,5)).^2 + (z(:,6) - zRef(:,6)).^2);
err  = max([err1 err2 err3], [], 2);
end

function [t, x, v, a] = solveDamped(M, C, K, x0, v0, tspan)
    n = size(M, 1);
    x0 = x0(:); v0 = v0(:);
    if ~isequal(size(M), [n n]) || ~isequal(size(C), [n n]) || ~isequal(size(K), [n n])
        error('M, C, and K must be square matrices with matching dimensions');
    end
    if numel(x0) ~= n || numel(v0) ~= n
        error('Initial displacement and velocity vectors must match the number of DOFs');
    end
    if rcond(M) < 1e-12
        error('M must be invertible');
    end
    y0 = [x0; v0];
    function dydt = odefun(~, y)
        dydt = zeros(2*n, 1);
        dydt(1:n) = y(n+1:2*n);
        dydt(n+1:2*n) = M \ (-(C * y(n+1:2*n) + K * y(1:n)));
    end
    options = odeset('RelTol', 1e-6, 'AbsTol', 1e-9);
    [t, y] = ode45(@odefun, tspan, y0, options);
    x = y(:, 1:n);
    v = y(:, n+1:2*n);
    m = length(t);
    a = zeros(m, n);
    for i = 1:m
        a(i, :) = (M \ (-(C * v(i, :)' + K * x(i, :)')))';
    end
end

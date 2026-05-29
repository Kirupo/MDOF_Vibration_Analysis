function [t, x, v, a] = solveForcedDamped(M, C, K, x0, v0, F_amp, F_freq, tspan)
    n = size(M, 1);
    x0 = x0(:); v0 = v0(:); F_amp = F_amp(:); F_freq = F_freq(:);
    if ~isequal(size(M), [n n]) || ~isequal(size(C), [n n]) || ~isequal(size(K), [n n])
        error('M, C, and K must be square matrices with matching dimensions');
    end
    if any([numel(x0), numel(v0), numel(F_amp), numel(F_freq)] ~= n)
        error('Initial conditions and force vectors must match the number of DOFs');
    end
    if rcond(M) < 1e-12
        error('M must be invertible');
    end
    y0 = [x0; v0];
    function F = forcingFunction(t_val)
        F = F_amp .* sin(F_freq .* t_val);
    end
    function dydt = odefun(t, y)
        dydt = zeros(2*n, 1);
        dydt(1:n) = y(n+1:2*n);
        dydt(n+1:2*n) = M \ (-C * y(n+1:2*n) - K * y(1:n) + forcingFunction(t));
    end
    options = odeset('RelTol', 1e-6, 'AbsTol', 1e-9);
    [t, y] = ode45(@odefun, tspan, y0, options);
    x = y(:, 1:n);
    v = y(:, n+1:2*n);
    m = length(t);
    a = zeros(m, n);
    for i = 1:m
        a(i, :) = (M \ (-C * v(i, :)' - K * x(i, :)' + forcingFunction(t(i))))';
    end
end

function [naturalFreq, modeShapes, wn_rad] = modalAnalysis(M, K)
    if nargin < 2
        error('Usage: [f, modes, w] = modalAnalysis(M, K)');
    end
    if ~ismatrix(M) || ~ismatrix(K) || size(M, 1) ~= size(M, 2) || ~isequal(size(M), size(K))
        error('M and K must be square matrices with the same dimensions');
    end

    n = size(M, 1);
    try
        [modeShapes, lambdaMatrix] = eig(K, M);
    catch
        error('Eigenvalue problem failed');
    end

    lambdaValues = real(diag(lambdaMatrix));
    lambdaValues(abs(lambdaValues) < 1e-10) = 0;
    if any(lambdaValues < 0)
        error('The system has negative eigenvalues. Check M and K.');
    end

    wn_rad = sqrt(lambdaValues);
    naturalFreq = wn_rad / (2 * pi);
    [naturalFreq, idx] = sort(naturalFreq);
    wn_rad = wn_rad(idx);
    modeShapes = real(modeShapes(:, idx));

    for i = 1:n
        modalMass = modeShapes(:, i)' * M * modeShapes(:, i);
        if abs(modalMass) > 1e-12
            modeShapes(:, i) = modeShapes(:, i) / sqrt(abs(modalMass));
        end

        lastNonzero = find(abs(modeShapes(:, i)) > 1e-10, 1, 'last');
        if ~isempty(lastNonzero) && modeShapes(lastNonzero, i) < 0
            modeShapes(:, i) = -modeShapes(:, i);
        end
    end
end

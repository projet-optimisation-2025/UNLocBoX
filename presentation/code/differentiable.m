% Fonction différentiable : f(x) = 5‖Ax - y‖₂² 
f.eval = @(x) 5 * norm(A*x - y)^2;
f.grad = @(x) 10 * A' * (A*x - y);
f.beta = 10 * norm(A)^2; % Lipschitz
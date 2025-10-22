% Fonction non-différentiable : f(x) = λ‖x‖₁ 
f.eval = @(x) lambda * norm(x, 1);
f.prox = @(x, T) prox_l1(x, lambda * T);
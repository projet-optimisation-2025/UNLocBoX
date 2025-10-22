% Contrainte : ‖x‖₂ ≤ 2
param_proj.epsilon = 2;
f.prox = @(x, T) proj_b2(x, 0, param_proj);
f.eval = @(x) eps;
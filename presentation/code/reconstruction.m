%% Reconstruction d'image avec UNLocBoX

% Fonction TV (non-différentiable)
param_tv.verbose = 1;
param_tv.maxit = 50;
f1.prox = @(x, T) prox_tv(x, T, param_tv);
f1.eval = @(x) norm_tv(x);

% Contrainte L2 (projection)
param_proj.epsilon = sqrt(sigma_noise^2 * numel(im_original) * p);
param_proj.A = A;
param_proj.At = A;
param_proj.y = y;
param_proj.verbose = 1;
f2.prox = @(x, T) proj_b2(x, T, param_proj);
f2.eval = @(x) eps;

% Résolution
param.verbose = 1;
param.maxit = 100;
param.tol = 1e-5;
param.gamma = 1;
sol = solvep(y, {f1, f2}, param);
% 1. Initialisation
init_unlocbox();
lambda = 0.1; % Poids de régularisation
x0 = zeros(N, 1); % Point de départ

% 2. Définir f1 (Lisse)
f1.eval = @(x) norm(A*x-y)^2;
f1.grad = @(x) 2*A'*(A*x-y);
f1.beta = 2 * norm(A)^2; % Constante de Lipschitz 

% 3. Définir f2 (Non Lisse)
f2.eval = @(x) lambda * norm(x, 1);
f2.prox = @(x, T) prox_l1(x, lambda * T); % Opérateur proximal 

% 4. Paramètres de convergence
param.maxit = 200; % Max iterations [cite: 302]
param.tol = 1e-4;  % Tolérance d'arrêt [cite: 302]
param.verbose = 1; % Niveau de log [cite: 302]

% 5. Résoudre
% Le solver 'solvep' choisit automatiquement forward_backward
[sol, info] = solvep(x0, {f1, f2}, param); % [cite: 32, 177, 771]

% ... (avant de lancer solvep)
fig = figure;
param.do_sol = @(x) plot_objective(x, fig); % [cite: 362, 393]

% Lancer le solver
[sol, info] = solvep(x0, {f1, f2}, param);

% Le graphique 'fig' montrera la convergence [cite: 405]

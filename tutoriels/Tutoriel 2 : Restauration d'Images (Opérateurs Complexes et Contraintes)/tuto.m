% --- Résolution du Problème I (Contrainte) ---
% f1 (TV) est défini comme ci-dessus
% f2 (Contrainte) est défini comme ci-dessus

param_dr.maxit = 100; [cite: 502, 866]
param_dr.tol = 1e-5;  [cite: 500, 867]
param_dr.gamma = 1.0; % Pas de temps manuel requis pour DR [cite: 500, 868]
param_dr.verbose = 1;

% Sélection manuelle de Douglas-Rachford (obligatoire)
[sol_I, info_I] = douglas_rachford(y, f1, f2, param_dr); % [cite: 500, 869]


% --- Résolution du Problème II (Régularisation) ---
% f1 (TV) est défini comme ci-dessus
% f3 (Lisse L2) est défini comme ci-dessus

param_fb.maxit = 100; [cite: 961]
param_fb.tol = 1e-5;  [cite: 961]
param_fb.verbose = 1;
% Pas besoin de 'param.gamma', il sera auto-calculé grâce à f3.beta [cite: 879]

% On peut utiliser 'solvep' qui choisira forward_backward
[sol_II, info_II] = solvep(y, {f1, f3}, param_fb); % [cite: 871, 963]


% ... (avant de lancer le solver)
fig = figure(100);
param_fb.do_sol = @(x) plot_image(x, fig); % 

% Lancer le solver
[sol_II, info_II] = solvep(y, {f1, f3}, param_fb);

% Visualisation finale
figure;
subplot(1, 3, 1); imagesc(im_original); title('Original'); [cite: 792, 935]
subplot(1, 3, 2); imagesc(y); title('Mesures (Pixels manquants)'); [cite: 792, 941]
subplot(1, 3, 3); imagesc(sol_II); title('Image Reconstruite (Problème II)'); [cite: 881, 904, 965]

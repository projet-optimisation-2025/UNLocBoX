% Plugin pour visualisation
fig = figure(100);
param.do_sol = @(x) plot_image(x, fig);

% Plugin pas de temps adaptatif
param.do_ts = @(x) log_decreasing_ts(x, gamma_in, gamma_fin, nit);
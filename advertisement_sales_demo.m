clear;
clc;
close all;

%% Parametreler
T = 300;                 % 300 gün
rng(1);                  % Aynı rastgele sayıları üret

Advertisement = randn(T,1);
Sales = zeros(T,1);

%% Satışları üret

for t = 2:T

    Sales(t) = ...
        0.7*Sales(t-1) + ...          % Satış kendi geçmişinden etkileniyor
        0.8*Advertisement(t-1) + ...  % Reklam satışları etkiliyor
        0.5*randn;                    % Gürültü

end

%% Çiz

figure;

subplot(2,1,1)
plot(Advertisement)
title('Advertisement')

subplot(2,1,2)
plot(Sales)
title('Sales')

%% MVGC formatı

X = [Advertisement'; Sales'];

[n,m] = size(X);

disp(size(X))

%% Model order estimation

momax = 10;

[AIC,BIC,moAIC,moBIC] = tsdata_to_infocrit(X,momax);

fprintf('\n');
fprintf('Best AIC model order : %d\n',moAIC);
fprintf('Best BIC model order : %d\n',moBIC);

%% 5) Estimate VAR model

[A,SIG] = tsdata_to_var(X,moAIC);

disp('Coefficient matrix A:')
disp(A)

disp('Residual covariance matrix SIG:')
disp(SIG);

%% Pairwise Granger Causality

F = var_to_pwcgc(A,SIG,X);

disp(F)
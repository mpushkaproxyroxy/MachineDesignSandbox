function bearing_module()
% BEARING_MODULE  Basic rolling-element bearing life estimator.

clc;
fprintf('================ ROLLING BEARING LIFE ================\n');

bearingType = inputDefault('Enter 1 for ball bearing or 2 for roller bearing',1);
C = inputDefault('Dynamic load rating C [kN]',35);
P = inputDefault('Equivalent dynamic load P [kN]',8);
n = inputDefault('Speed n [rpm]',1200);
targetHours = inputDefault('Target life [hours]',10000);

if bearingType == 1
    a = 3;
    name = 'Ball bearing';
else
    a = 10/3;
    name = 'Roller bearing';
end

L10_rev = (C/P)^a * 1e6;
L10_h = L10_rev/(60*n);

fprintf('\nResults:\n');
fprintf('Type = %s\n',name);
fprintf('L10 life = %.4e rev\n',L10_rev);
fprintf('L10 life = %.4f h\n',L10_h);
fprintf('Life ratio relative to target = %.4f\n',L10_h/targetHours);

Pvec = linspace(0.2*P,2.0*P,200);
Lvec = (C./Pvec).^a * 1e6/(60*n);

figure; plot(Pvec,Lvec,'LineWidth',1.8); grid on;
xlabel('Equivalent load P [kN]');
ylabel('L10 life [h]');
title('Sensitivity: Bearing Life vs Equivalent Load');
end

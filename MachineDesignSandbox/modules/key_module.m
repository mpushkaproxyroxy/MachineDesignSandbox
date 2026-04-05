function key_module()
% KEY_MODULE  Key sizing based on shear and bearing pressure.

clc;
fprintf('================ KEY + KEYWAY SIZING ================\n');

T = inputDefault('Torque T [N*m]',220);
d = inputDefault('Shaft diameter d [mm]',35);
b = inputDefault('Key width b [mm]',10);
h = inputDefault('Key height h [mm]',8);
L = inputDefault('Key length L [mm]',40);
tau_allow = inputDefault('Allowable shear stress [MPa]',80);
sigma_c_allow = inputDefault('Allowable crushing stress [MPa]',160);

F = 2*T/(d/1000);                 % tangential force at shaft radius
tau_key = F/(b*L*1e-6);
sigma_c = F/((h/2)*L*1e-6);

n_shear = (tau_allow*1e6)/tau_key;
n_bearing = (sigma_c_allow*1e6)/sigma_c;

fprintf('\nResults:\n');
fprintf('Tangential force carried by key = %.4f N\n',F);
fprintf('Average key shear stress = %.4f MPa\n',tau_key/1e6);
fprintf('Average key bearing stress = %.4f MPa\n',sigma_c/1e6);
fprintf('Factor of safety in shear = %.4f\n',n_shear);
fprintf('Factor of safety in bearing = %.4f\n',n_bearing);

Lvec = linspace(10,100,150);
tauVec = F./(b*Lvec*1e-6)/1e6;
sigmaVec = F./((h/2)*Lvec*1e-6)/1e6;

figure; plot(Lvec,tauVec,'LineWidth',1.8); grid on;
xlabel('Key length [mm]'); ylabel('Shear stress [MPa]');
title('Sensitivity: Key Length vs Shear Stress');

figure; plot(Lvec,sigmaVec,'LineWidth',1.8); grid on;
xlabel('Key length [mm]'); ylabel('Bearing stress [MPa]');
title('Sensitivity: Key Length vs Bearing Stress');
end

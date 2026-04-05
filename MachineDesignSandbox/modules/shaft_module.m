function shaft_module()
% SHAFT_MODULE  Combined torsion + bending + fatigue first-pass sizing.

clc;
fprintf('================ SHAFT STRESS + SIZING ================\n');

PkW = inputDefault('Transmitted power P [kW]',8);
n = inputDefault('Rotational speed n [rpm]',1500);
M = inputDefault('Maximum bending moment M [N*m]',180);
d = inputDefault('Shaft diameter d [mm]',30);
Kt = inputDefault('Stress concentration factor Kt',1.6);
Sy = inputDefault('Yield strength Sy [MPa]',370);
Se = inputDefault('Modified endurance limit Se [MPa]',180);

Pin = PkW*1000;
omega = 2*pi*n/60;
T = Pin/omega;
d_m = d/1000;

tau = 16*T/(pi*d_m^3);
sigma_b = 32*M/(pi*d_m^3);
sigma_vm = sqrt((Kt*sigma_b)^2 + 3*(Kt*tau)^2);

ny = (Sy*1e6)/sigma_vm;
nf = (Se*1e6)/sigma_vm;

fprintf('\nResults:\n');
fprintf('Torque T = %.4f N*m\n',T);
fprintf('Bending stress sigma_b = %.4f MPa\n',sigma_b/1e6);
fprintf('Torsional stress tau = %.4f MPa\n',tau/1e6);
fprintf('Von Mises stress = %.4f MPa\n',sigma_vm/1e6);
fprintf('Yield factor of safety n_y = %.4f\n',ny);
fprintf('Fatigue factor estimate n_f = %.4f\n',nf);

fprintf('\nDesign notes:\n');
fprintf('- Increase diameter first when both bending and torsion are present.\n');
fprintf('- Keyways/shoulders often control design through Kt and fatigue.\n');
fprintf('- Long shafts may be controlled by deflection or critical speed before stress.\n');

dVec = linspace(10,80,200);
nVec = zeros(size(dVec));
for k = 1:numel(dVec)
    dk = dVec(k)/1000;
    svm = sqrt((Kt*32*M/(pi*dk^3))^2 + 3*(Kt*16*T/(pi*dk^3))^2);
    nVec(k) = (Sy*1e6)/svm;
end

figure; plot(dVec,nVec,'LineWidth',1.8); grid on;
xlabel('Shaft diameter [mm]');
ylabel('Yield factor of safety');
title('Sensitivity: Shaft Diameter vs Factor of Safety');
end

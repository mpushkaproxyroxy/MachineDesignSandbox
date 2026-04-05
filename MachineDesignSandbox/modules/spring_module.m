function spring_module()
% SPRING_MODULE  Compression spring first-pass calculations.

clc;
fprintf('================ COMPRESSION SPRING ==================\n');

d = inputDefault('Wire diameter d [mm]',4);
D = inputDefault('Mean coil diameter D [mm]',24);
Na = inputDefault('Active coils N_a',8);
G = inputDefault('Shear modulus G [GPa]',79);
F = inputDefault('Applied force F [N]',300);
Sy = inputDefault('Material shear yield estimate [MPa]',700);

C = D/d;
Kw = (4*C-1)/(4*C-4) + 0.615/C;
k = (G*1e9)*(d/1000)^4/(8*(D/1000)^3*Na);
delta = F/k;
tau = Kw*8*F*(D/1000)/(pi*(d/1000)^3);
n = (Sy*1e6)/tau;

fprintf('\nResults:\n');
fprintf('Spring index C = %.4f\n',C);
fprintf('Wahl factor K_w = %.4f\n',Kw);
fprintf('Spring rate k = %.4f N/m\n',k);
fprintf('Deflection delta = %.4f mm\n',delta*1000);
fprintf('Max shear stress = %.4f MPa\n',tau/1e6);
fprintf('Safety factor estimate = %.4f\n',n);

dVec = linspace(2,8,100);
kVec = (G*1e9)*(dVec/1000).^4./(8*(D/1000)^3*Na);
figure; plot(dVec,kVec,'LineWidth',1.8); grid on;
xlabel('Wire diameter [mm]'); ylabel('Spring rate [N/m]');
title('Sensitivity: Wire Diameter vs Spring Rate');
end

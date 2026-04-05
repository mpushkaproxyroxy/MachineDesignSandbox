function degradation_module()
% DEGRADATION_MODULE  Simple wear / decay / thermal trend sandbox.

clc;
fprintf('=========== WEAR / THERMAL / DEGRADATION ============\n');

P0 = inputDefault('Initial normalized property P0',1.0);
k = inputDefault('Exponential degradation rate k [1/year]',0.08);
years = inputDefault('Duration [years]',10);
wear0 = inputDefault('Initial wear depth [mm]',0.0);
wearRate = inputDefault('Linear wear rate [mm/year]',0.06);
Tstart = inputDefault('Initial operating temperature [degC]',40);
dTperUnit = inputDefault('Additional temperature rise per load factor [degC]',18);
loadFactor = inputDefault('Load factor multiplier',1.4);

t = linspace(0,years,200);
prop = P0*exp(-k*t);
wear = wear0 + wearRate*t;
Temp = Tstart + dTperUnit*loadFactor*(1-exp(-0.35*t));

fprintf('\nResults:\n');
fprintf('Property after %.2f years = %.4f\n',years,prop(end));
fprintf('Wear depth after %.2f years = %.4f mm\n',years,wear(end));
fprintf('Asymptotic operating temperature estimate = %.4f degC\n',Temp(end));

figure; plot(t,prop,'LineWidth',1.8); grid on;
xlabel('Time [years]'); ylabel('Normalized property');
title('Material / Performance Decay');

figure; plot(t,wear,'LineWidth',1.8); grid on;
xlabel('Time [years]'); ylabel('Wear depth [mm]');
title('Wear Growth');

figure; plot(t,Temp,'LineWidth',1.8); grid on;
xlabel('Time [years]'); ylabel('Operating temperature [degC]');
title('Thermal Trend Estimate');
end

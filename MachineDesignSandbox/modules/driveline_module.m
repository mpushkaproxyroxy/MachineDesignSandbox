function driveline_module()
% DRIVELINE_MODULE  Multi-stage speed/torque/power progression.

clc;
fprintf('================ DRIVELINE SUMMARY ===================\n');

Pin_kW = inputDefault('Input power [kW]',10);
n0 = inputDefault('Input speed [rpm]',2000);

i1 = inputDefault('Stage 1 ratio',3.0);
eta1 = inputDefault('Stage 1 efficiency',0.97);

i2 = inputDefault('Stage 2 ratio',2.0);
eta2 = inputDefault('Stage 2 efficiency',0.95);

i3 = inputDefault('Stage 3 ratio',1.5);
eta3 = inputDefault('Stage 3 efficiency',0.96);

Pin = Pin_kW*1000;
labels = {'Input','Stage 1','Stage 2','Stage 3'};
speed = zeros(1,4);
power = zeros(1,4);
torque = zeros(1,4);

speed(1) = n0;
power(1) = Pin;
torque(1) = power(1)/(2*pi*speed(1)/60);

ratios = [1 i1 i2 i3];
etas = [1 eta1 eta2 eta3];

for k = 2:4
    speed(k) = speed(k-1)/ratios(k);
    power(k) = power(k-1)*etas(k);
    torque(k) = power(k)/(2*pi*speed(k)/60);
end

fprintf('\nStage-by-stage results:\n');
for k = 1:4
    fprintf('%s: n = %.4f rpm, P = %.4f W, T = %.4f N*m\n',labels{k},speed(k),power(k),torque(k));
end

figure; plot(1:4,speed,'-o','LineWidth',1.8); grid on;
xticks(1:4); xticklabels(labels);
ylabel('Speed [rpm]'); title('Driveline Speed Progression');

figure; plot(1:4,torque,'-o','LineWidth',1.8); grid on;
xticks(1:4); xticklabels(labels);
ylabel('Torque [N*m]'); title('Driveline Torque Progression');

figure; plot(1:4,power,'-o','LineWidth',1.8); grid on;
xticks(1:4); xticklabels(labels);
ylabel('Power [W]'); title('Driveline Power Progression');
end

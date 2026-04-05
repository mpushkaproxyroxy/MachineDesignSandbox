function flexible_module()
% FLEXIBLE_MODULE  Belts and chains.

clc;
fprintf('================ BELTS + CHAINS =====================\n');
fprintf(' 1. Belt\n');
fprintf(' 2. Chain\n');

sub = inputDefault('Select type',1);

switch sub
    case 1
        PkW = inputDefault('Power P [kW]',3);
        v = inputDefault('Belt speed v [m/s]',12);
        mu = inputDefault('Friction coefficient mu',0.30);
        thetaDeg = inputDefault('Wrap angle theta [deg]',170);
        m = inputDefault('Mass per unit length [kg/m]',0.25);
        A = inputDefault('Cross-sectional area [mm^2]',120);
        sigmaAllow = inputDefault('Allowable stress [MPa]',4);

        P = PkW*1000;
        theta = deg2rad(thetaDeg);
        ratio = exp(mu*theta);
        dT = P/v;
        T2 = dT/(ratio-1);
        T1 = ratio*T2;
        Tc = m*v^2;
        sigma = T1/(A*1e-6);

        fprintf('\nResults:\n');
        fprintf('Tension ratio T1/T2 = %.4f\n',ratio);
        fprintf('Tight-side tension T1 = %.4f N\n',T1);
        fprintf('Slack-side tension T2 = %.4f N\n',T2);
        fprintf('Centrifugal tension = %.4f N\n',Tc);
        fprintf('Belt stress = %.4f MPa\n',sigma/1e6);
        fprintf('Stress utilization = %.4f %%\n',100*sigma/(sigmaAllow*1e6));

        thetaVec = linspace(90,200,100);
        ratioVec = exp(mu*deg2rad(thetaVec));
        figure; plot(thetaVec,ratioVec,'LineWidth',1.8); grid on;
        xlabel('Wrap angle [deg]'); ylabel('T1/T2');
        title('Sensitivity: Belt Tension Ratio vs Wrap Angle');

    case 2
        PkW = inputDefault('Power P [kW]',4);
        n1 = inputDefault('Driver speed n1 [rpm]',600);
        z1 = inputDefault('Driver teeth z1',18);
        z2 = inputDefault('Driven teeth z2',42);
        p = inputDefault('Chain pitch p [mm]',12.7);
        eta = inputDefault('Efficiency eta [0-1]',0.97);

        P = PkW*1000;
        omega1 = 2*pi*n1/60;
        T1 = P/omega1;
        d1 = (p/1000)/sin(pi/z1);
        Ft = 2*T1/d1;
        i = z2/z1;
        n2 = n1/i;
        T2 = eta*P/(2*pi*n2/60);

        fprintf('\nResults:\n');
        fprintf('Approx pitch diameter d1 = %.4f m\n',d1);
        fprintf('Ratio i = %.4f\n',i);
        fprintf('Chain pull = %.4f N\n',Ft);
        fprintf('Output speed n2 = %.4f rpm\n',n2);
        fprintf('Output torque T2 = %.4f N*m\n',T2);

        zVec = 10:40;
        dVec = (p/1000)./sin(pi./zVec);
        figure; plot(zVec,dVec,'LineWidth',1.8); grid on;
        xlabel('Teeth count'); ylabel('Pitch diameter [m]');
        title('Sensitivity: Sprocket Teeth vs Pitch Diameter');

    otherwise
        fprintf('Invalid selection.\n');
end
end

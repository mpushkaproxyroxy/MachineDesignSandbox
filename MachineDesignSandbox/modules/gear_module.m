function gear_module()
% GEAR_MODULE  Spur/helical/bevel/worm first-pass design tool.

clc;
fprintf('================ GEAR GEOMETRY + FORCE ANALYSIS ================\n');
fprintf('  1. Spur / Helical pair\n');
fprintf('  2. Bevel pair\n');
fprintf('  3. Worm set\n');
fprintf('===============================================================\n');

sub = inputDefault('Select gear type',1);

switch sub
    case 1
        fprintf('\n--- Spur / Helical pair ---\n');
        gearType = inputDefault('Enter 1 for spur or 2 for helical',2);
        PkW = inputDefault('Input power P [kW]',5);
        n1 = inputDefault('Pinion speed n1 [rpm]',1800);
        z1 = inputDefault('Pinion teeth z1',20);
        z2 = inputDefault('Gear teeth z2',60);
        mn = inputDefault('Normal module m_n [mm]',3);
        phi_n_deg = inputDefault('Normal pressure angle phi_n [deg]',20);
        beta_deg = 0;
        if gearType == 2
            beta_deg = inputDefault('Helix angle beta [deg]',20);
        end
        eta = inputDefault('Mesh efficiency eta [0-1]',0.97);

        beta = deg2rad(beta_deg);
        phi_n = deg2rad(phi_n_deg);

        mt = mn / cos(beta);
        d1 = mt*z1;
        d2 = mt*z2;
        i = z2/z1;

        omega1 = 2*pi*n1/60;
        Pin = PkW*1000;
        T1 = Pin/omega1;
        Ft = 2*T1/(d1/1000);

        phi_t = atan(tan(phi_n)/cos(beta));
        Fr = Ft*tan(phi_t);
        Fa = Ft*tan(beta);

        n2 = n1/i;
        Pout = Pin*eta;
        T2 = Pout/(2*pi*n2/60);
        Ploss = Pin - Pout;

        fprintf('\nResults:\n');
        fprintf('Ratio i = %.4f\n',i);
        fprintf('Transverse module m_t = %.4f mm\n',mt);
        fprintf('Pinion pitch diameter d1 = %.4f mm\n',d1);
        fprintf('Gear pitch diameter d2 = %.4f mm\n',d2);
        fprintf('Transverse pressure angle phi_t = %.4f deg\n',rad2deg(phi_t));
        fprintf('Input torque T1 = %.4f N*m\n',T1);
        fprintf('Output speed n2 = %.4f rpm\n',n2);
        fprintf('Tangential force Ft = %.4f N\n',Ft);
        fprintf('Radial force Fr = %.4f N\n',Fr);
        fprintf('Axial force Fa = %.4f N\n',Fa);
        fprintf('Output torque T2 = %.4f N*m\n',T2);
        fprintf('Estimated mesh power loss = %.4f W\n',Ploss);

        fprintf('\nDesign notes:\n');
        fprintf('- Ft drives torque transfer.\n');
        fprintf('- Fr loads bearings and housing radially.\n');
        fprintf('- Fa is zero for spur; nonzero for helical and must be carried by thrust bearings.\n');
        fprintf('- Helical gears improve smoothness/contact ratio but introduce axial thrust.\n');

        muVec = linspace(0.01,0.12,100);
        etaVec = max(0.80, min(0.995, eta - 1.3*(muVec-0.04)));
        lossVec = Pin*(1-etaVec);

        figure; bar([Ft Fr Fa]); grid on;
        xticklabels({'Ft','Fr','Fa'});
        ylabel('Force [N]');
        title('Gear Force Components');

        figure; plot(muVec,etaVec,'LineWidth',1.8); grid on;
        xlabel('\mu'); ylabel('\eta');
        title('Sensitivity: Estimated Gear Efficiency vs Friction');

        figure; plot(muVec,lossVec,'LineWidth',1.8); grid on;
        xlabel('\mu'); ylabel('Loss power [W]');
        title('Sensitivity: Gear Thermal Loss vs Friction');

    case 2
        fprintf('\n--- Bevel pair ---\n');
        PkW = inputDefault('Input power P [kW]',4);
        n1 = inputDefault('Input speed n1 [rpm]',1200);
        z1 = inputDefault('Pinion teeth z1',18);
        z2 = inputDefault('Gear teeth z2',36);
        d1 = inputDefault('Pinion mean pitch diameter d1 [mm]',90);
        phi_deg = inputDefault('Pressure angle phi [deg]',20);
        eta = inputDefault('Efficiency eta [0-1]',0.96);

        phi = deg2rad(phi_deg);
        delta1 = atan(z1/z2);
        delta2 = pi/2 - delta1;
        Pin = PkW*1000;
        omega1 = 2*pi*n1/60;
        T1 = Pin/omega1;
        Ft = 2*T1/(d1/1000);
        Fr = Ft*tan(phi)*cos(delta1);
        Fa = Ft*tan(phi)*sin(delta1);
        i = z2/z1;
        n2 = n1/i;
        Pout = Pin*eta;
        T2 = Pout/(2*pi*n2/60);

        fprintf('\nResults:\n');
        fprintf('Ratio i = %.4f\n',i);
        fprintf('Pinion cone angle delta1 = %.4f deg\n',rad2deg(delta1));
        fprintf('Gear cone angle delta2 = %.4f deg\n',rad2deg(delta2));
        fprintf('Ft = %.4f N\n',Ft);
        fprintf('Fr = %.4f N\n',Fr);
        fprintf('Fa = %.4f N\n',Fa);
        fprintf('Output speed n2 = %.4f rpm\n',n2);
        fprintf('Output torque T2 = %.4f N*m\n',T2);

        figure; bar([Ft Fr Fa]); grid on;
        xticklabels({'Ft','Fr','Fa'});
        ylabel('Force [N]');
        title('Bevel Gear Force Components');

    case 3
        fprintf('\n--- Worm set ---\n');
        PkW = inputDefault('Input power P [kW]',2);
        n1 = inputDefault('Worm speed n1 [rpm]',1750);
        starts = inputDefault('Number of worm starts',2);
        Ng = inputDefault('Wheel teeth',40);
        dw = inputDefault('Worm pitch diameter d_w [mm]',50);
        lambda_deg = inputDefault('Lead angle lambda [deg]',20);
        phi_deg = inputDefault('Pressure angle phi [deg]',20);
        mu = inputDefault('Friction coefficient mu',0.06);

        Pin = PkW*1000;
        omega1 = 2*pi*n1/60;
        T1 = Pin/omega1;
        Ft = 2*T1/(dw/1000);

        lambda = deg2rad(lambda_deg);
        phi = deg2rad(phi_deg);

        eta = tan(lambda)/tan(lambda + atan(mu));
        eta = max(0.30,min(0.98,eta));

        i = Ng/starts;
        n2 = n1/i;
        Pout = Pin*eta;
        T2 = Pout/(2*pi*n2/60);
        Ploss = Pin-Pout;

        Fn = Ft/(cos(phi)*cos(lambda));
        Fr = Ft*tan(phi);
        Fa = Ft*tan(lambda);

        fprintf('\nResults:\n');
        fprintf('Ratio i = %.4f\n',i);
        fprintf('Efficiency eta = %.4f\n',eta);
        fprintf('Output speed n2 = %.4f rpm\n',n2);
        fprintf('Output torque T2 = %.4f N*m\n',T2);
        fprintf('Ft = %.4f N\n',Ft);
        fprintf('Fn = %.4f N\n',Fn);
        fprintf('Fr = %.4f N\n',Fr);
        fprintf('Fa = %.4f N\n',Fa);
        fprintf('Power loss = %.4f W\n',Ploss);

        lambdaVec = linspace(5,35,120);
        etaVec = tan(deg2rad(lambdaVec))./tan(deg2rad(lambdaVec)+atan(mu));
        etaVec = max(0.2,min(0.98,etaVec));

        figure; plot(lambdaVec,etaVec,'LineWidth',1.8); grid on;
        xlabel('Lead angle [deg]'); ylabel('Efficiency');
        title('Worm Efficiency vs Lead Angle');

        figure; plot(lambdaVec,Pin*(1-etaVec),'LineWidth',1.8); grid on;
        xlabel('Lead angle [deg]'); ylabel('Power loss [W]');
        title('Worm Thermal Loss vs Lead Angle');

    otherwise
        fprintf('Invalid gear selection.\n');
end
end

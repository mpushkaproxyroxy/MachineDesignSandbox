function friction_module()
% FRICTION_MODULE  Clutch and brake torque + thermal dissipation.

clc;
fprintf('================ CLUTCHES + BRAKES ===================\n');
fprintf(' 1. Clutch\n');
fprintf(' 2. Brake\n');

sub = inputDefault('Select type',1);

switch sub
    case 1
        mu = inputDefault('Friction coefficient mu',0.32);
        W = inputDefault('Clamp load W [N]',3000);
        ri = inputDefault('Inner radius r_i [mm]',50);
        ro = inputDefault('Outer radius r_o [mm]',90);
        nSurf = inputDefault('Number of active surfaces',2);
        rpm = inputDefault('Slip speed [rpm]',1200);
        tSlip = inputDefault('Slip duration [s]',2.0);
        mode = inputDefault('1 = uniform pressure, 2 = uniform wear',2);

        ri = ri/1000; ro = ro/1000;
        if mode == 1
            Rm = (2/3)*((ro^3-ri^3)/(ro^2-ri^2));
            modeName = 'Uniform pressure';
        else
            Rm = (ro+ri)/2;
            modeName = 'Uniform wear';
        end

        Tcap = mu*W*Rm*nSurf;
        omega = 2*pi*rpm/60;
        Eslip = Tcap*omega*tSlip;
        A = pi*(ro^2-ri^2);
        pAvg = W/A;

        fprintf('\nResults:\n');
        fprintf('Assumption = %s\n',modeName);
        fprintf('Mean radius = %.4f m\n',Rm);
        fprintf('Torque capacity = %.4f N*m\n',Tcap);
        fprintf('Average pressure = %.4f MPa\n',pAvg/1e6);
        fprintf('Slip energy dissipated = %.4f J\n',Eslip);

        Wvec = linspace(500,8000,120);
        Tvec = mu*Wvec*Rm*nSurf;
        figure; plot(Wvec,Tvec,'LineWidth',1.8); grid on;
        xlabel('Clamp load [N]'); ylabel('Torque capacity [N*m]');
        title('Sensitivity: Clutch Torque Capacity vs Clamp Load');

    case 2
        mu = inputDefault('Friction coefficient mu',0.38);
        Fn = inputDefault('Normal force per interface [N]',2500);
        rEff = inputDefault('Effective radius [mm]',110);
        nSurf = inputDefault('Number of active interfaces',2);
        mass = inputDefault('Equivalent mass [kg]',300);
        v0 = inputDefault('Initial speed [m/s]',20);
        mRotor = inputDefault('Effective heated mass [kg]',5);
        cp = inputDefault('Specific heat [J/kg-K]',500);

        rEff = rEff/1000;
        Tbrake = mu*Fn*rEff*nSurf;
        KE = 0.5*mass*v0^2;
        dT = KE/(mRotor*cp);

        fprintf('\nResults:\n');
        fprintf('Brake torque capacity = %.4f N*m\n',Tbrake);
        fprintf('Energy to dissipate = %.4f J\n',KE);
        fprintf('Approx temperature rise per stop = %.4f degC\n',dT);

        vVec = linspace(5,40,120);
        dTVec = 0.5*mass*vVec.^2/(mRotor*cp);

        figure; plot(vVec,dTVec,'LineWidth',1.8); grid on;
        xlabel('Initial speed [m/s]'); ylabel('Temperature rise [degC]');
        title('Sensitivity: Brake Thermal Rise vs Speed');

    otherwise
        fprintf('Invalid selection.\n');
end
end

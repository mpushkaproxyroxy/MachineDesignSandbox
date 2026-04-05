function fastener_module()
% FASTENER_MODULE  Preload, external load sharing, and separation check.

clc;
fprintf('================ FASTENER / BOLT CHECK ================\n');

At = inputDefault('Bolt tensile stress area A_t [mm^2]',84.3);
proof = inputDefault('Proof strength S_p [MPa]',600);
Fi_frac = inputDefault('Initial preload fraction of proof load',0.75);
Pext = inputDefault('External tensile load on joint [N]',15000);
C = inputDefault('Joint stiffness constant C (0 to 1)',0.25);

Fp = proof*1e6*(At*1e-6);
Fi = Fi_frac*Fp;
deltaFb = C*Pext;
Fb = Fi + deltaFb;
Fm = Fi - (1-C)*Pext;

nProof = Fp/Fb;
sepMargin = Fm;

fprintf('\nResults:\n');
fprintf('Proof load F_p = %.4f N\n',Fp);
fprintf('Initial preload F_i = %.4f N\n',Fi);
fprintf('Bolt load after external load F_b = %.4f N\n',Fb);
fprintf('Member compressive reserve F_m = %.4f N\n',Fm);
fprintf('Proof safety factor = %.4f\n',nProof);

if sepMargin > 0
    fprintf('Joint remains clamped; no separation predicted.\n');
else
    fprintf('Joint separation predicted under given external load.\n');
end

Pvec = linspace(0,2*Pext,150);
FbVec = Fi + C*Pvec;
FmVec = Fi - (1-C)*Pvec;

figure; plot(Pvec,FbVec,'LineWidth',1.8); hold on;
plot(Pvec,FmVec,'LineWidth',1.8); grid on;
xlabel('External load [N]');
ylabel('Force [N]');
title('Fastener Load Sharing');
legend('Bolt load','Member clamp force','Location','best');
end

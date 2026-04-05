function study_workflow_module()
% STUDY_WORKFLOW_MODULE  Text-based guidance for exam prep and problem solving.

clc;
fprintf('================ STUDY WORKFLOW =====================\n\n');

fprintf('Recommended machine-design exam workflow:\n\n');
fprintf('1. Identify component category:\n');
fprintf('   gear, shaft, bearing, spring, key, fastener, clutch, brake, belt, chain.\n\n');

fprintf('2. Write the power path first:\n');
fprintf('   P -> n -> T -> force -> stress -> failure mode -> factor of safety.\n\n');

fprintf('3. Ask what the instructor likely wants:\n');
fprintf('   geometry? force components? stress? life? thermal rise? sizing? material choice?\n\n');

fprintf('4. Convert units immediately.\n\n');

fprintf('5. For rotating systems, always compute torque early:\n');
fprintf('   T = P / omega\n\n');

fprintf('6. For gears:\n');
fprintf('   compute ratio, pitch diameters, Ft first, then Fr/Fa.\n\n');

fprintf('7. For shafts:\n');
fprintf('   combine bending and torsion, then check yield and fatigue.\n\n');

fprintf('8. For bearings:\n');
fprintf('   reduce to equivalent load P, then use L10.\n\n');

fprintf('9. For clutches/brakes:\n');
fprintf('   torque capacity first, then heat/energy.\n\n');

fprintf('10. For belts/chains:\n');
fprintf('    establish speed ratio, tight/slack tension or chain pull, then stress/wear concerns.\n\n');

fprintf('11. End every solution with:\n');
fprintf('    - controlling failure mode\n');
fprintf('    - major assumption\n');
fprintf('    - whether redesign is needed\n\n');
end

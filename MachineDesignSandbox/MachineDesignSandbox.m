function MachineDesignSandbox()
% MachineDesignSandbox
% Interactive command-center for common machine design calculations.
%
% This toolbox is intended for senior mechanical engineering students.
% It supports exam-style plug-and-chug workflows plus sensitivity plots.

clc;
fprintf('===============================================================\n');
fprintf('                 MACHINE DESIGN SANDBOX\n');
fprintf('===============================================================\n');
fprintf('Topics:\n');
fprintf('  1. Gear geometry and force analysis\n');
fprintf('  2. Shaft stress and sizing\n');
fprintf('  3. Key and keyway sizing\n');
fprintf('  4. Bearing life (L10)\n');
fprintf('  5. Clutches and brakes\n');
fprintf('  6. Belts and chains\n');
fprintf('  7. Springs\n');
fprintf('  8. Fasteners\n');
fprintf('  9. Driveline stage summary\n');
fprintf(' 10. Wear / thermal / material degradation trends\n');
fprintf(' 11. Example study workflow\n');
fprintf(' 12. Exit\n');
fprintf('===============================================================\n');

keepRunning = true;

while keepRunning
    choice = input('Select module number: ');
    fprintf('\n');

    switch choice
        case 1
            gear_module();
        case 2
            shaft_module();
        case 3
            key_module();
        case 4
            bearing_module();
        case 5
            friction_module();
        case 6
            flexible_module();
        case 7
            spring_module();
        case 8
            fastener_module();
        case 9
            driveline_module();
        case 10
            degradation_module();
        case 11
            study_workflow_module();
        case 12
            keepRunning = false;
            fprintf('Exiting MachineDesignSandbox.\n');
        otherwise
            fprintf('Invalid selection. Choose 1 through 12.\n');
    end

    if keepRunning
        fprintf('\n---------------------------------------------------------------\n\n');
    end
end
end

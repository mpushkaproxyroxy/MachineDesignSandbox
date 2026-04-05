# MachineDesignSandbox

Interactive MATLAB toolbox for senior-level mechanical engineering students studying **machine design**.  
This package is built for **plug-and-chug design work**, **first-pass prediction**, **common homework/exam workflows**, and **sanity-check design calculations**.

## Scope

The package includes guided calculators and plots for:

- Spur / helical / bevel / worm gear geometry and force analysis
- Shaft torque, bending, von Mises stress, fatigue, and diameter sizing
- Keys and keyways
- Rolling-element bearing L10 life
- Clutches and brakes
- Belts and chains
- Springs
- Fastener preload and separation checks
- Simple driveline stage-by-stage power flow
- Material degradation / wear / thermal loss trend estimates

This is meant to feel like a **machine-design sandbox** rather than a single homework solver.

## Intended users

- Senior mechanical engineering students
- Students in machine design, components, power transmission, or driveline design
- Students who want a reusable reference tool for recurring exam/homework patterns

## Files

- `run_MachineDesignSandbox.m` — launch script
- `MachineDesignSandbox.m` — main interactive command-center
- `modules/` — module calculators
- `data/` — sample material and factor data
- `docs/FORMULA_GUIDE.md` — quick formula map
- `docs/EXAM_WORKFLOW.md` — recommended exam workflow

## How to run

1. Open MATLAB.
2. Add the project folder and subfolders to path:
   ```matlab
   addpath(genpath(pwd))
   ```
3. Run:
   ```matlab
   run_MachineDesignSandbox
   ```

## Design philosophy

This package emphasizes:

- direct inputs
- visible equations
- common design assumptions
- unit clarity
- plots that show parameter sensitivity
- educational explanations tied to machine-design exam habits

## Limitations

These are **first-pass models**, not certification tools.  
Users must verify:

- stress concentration factors
- AGMA / ISO factors
- actual dynamic loading
- detailed bearing catalog limits
- thermal boundary conditions
- fit / tolerance and manufacturability constraints
- material compatibility and surface treatment requirements

## Suggested GitHub repo description

Interactive MATLAB machine design sandbox for senior ME students: gears, shafts, bearings, brakes, clutches, belts, chains, springs, fasteners, drivelines, and first-pass design prediction tools.

## Suggested tags

`matlab` `mechanical-engineering` `machine-design` `gear-design` `shaft-design` `power-transmission` `engineering-education`

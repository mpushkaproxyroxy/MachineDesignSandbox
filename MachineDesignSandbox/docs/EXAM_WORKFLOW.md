# Exam Workflow

Use this sequence for most machine-design questions.

## 1) Name the component
Do not start with equations until the component family is known.

## 2) Determine what is transmitted
Usually:
- power
- speed
- torque
- force
- stress
- life

## 3) Convert all units
Use SI consistently unless the course is fully English-unit based.

## 4) Identify the primary failure mode
Typical examples:
- yielding
- fatigue
- wear
- surface crushing
- thermal fade
- buckling
- excessive deflection
- insufficient life

## 5) Pick the governing formula chain
Examples:

### Gear problem
power -> torque -> pitch force -> radial/axial loads -> stresses -> safety

### Shaft problem
power -> torque -> combined loading -> von Mises/fatigue -> diameter

### Bearing problem
load -> equivalent load -> L10 life

### Brake/clutch problem
normal force + friction + radius -> torque capacity -> energy/heat

### Belt/chain problem
ratio -> tension / chain pull -> stress / wear / speed effect

## 6) State the final engineering interpretation
Always end with one sentence answering:
- Is the design safe?
- What controls the design?
- What should be changed first?

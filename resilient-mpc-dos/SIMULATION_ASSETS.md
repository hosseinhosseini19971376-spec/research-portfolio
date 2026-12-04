# Simulation Models, Scripts, and Result Files

The simulation archive is available at [original-simulation-bundle.zip](source/original-simulation-bundle.zip). Preserve the archive's directory structure when extracting it.

## Simulink models

The archive contains 11 models grouped into three application cases.

### UPS systems — 5 models

- `LQR.slx`
- `laguerre.slx`
- `state-space.slx`
- `with-attack.slx`
- `without-attack.slx`

### Microgrid and distributed cooperative control — 3 models

- `Resilient MPC.slx`
- `With-Attack.slx`
- `without-attack.slx`

### Manipulators — 3 models

- `Resilient-MPC.slx`
- `With-Attack.slx`
- `Without-Attack.slx`

## MATLAB scripts

The archive contains three MATLAB scripts:

- UPS: `initialization.m`
- Microgrid: `Initialization.m`
- Manipulators: `Initialization.m`

The scripts are case-specific. Inspect each script before running the corresponding model.

## Result plots

Five PDF files are included:

- UPS: `ups1.pdf`, `ups2.pdf`
- Microgrid: `Figure.pdf`
- Manipulators: `x.pdf`, `xo.pdf`

## Workspace dependencies

- The models were saved in MATLAB/Simulink R2018b format.
- Ten models contain From Workspace references to `simulink_input` and/or `tuvar`.
- A separate MAT-file dataset defining these workspace signals is not included in the archive.
- The UPS and microgrid scripts have parameter-initialization sections commented out; their active sections read attack and logged-output signals for plotting.
- The manipulator script defines model matrices and controller parameters but does not define all From Workspace input signals.

Prepare the required workspace data and verify the model-specific initialization before expecting the simulations to run without modification.

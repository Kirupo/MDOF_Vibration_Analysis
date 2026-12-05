# MDOF vibration analysis GUI (MATLAB)

Mechanical Vibrations course project (AASTU, Electromechanical Engineering).
A MATLAB GUI for any n-degree-of-freedom spring–mass–damper chain: enter M, C, K, the initial conditions and harmonic
forces, and it computes the modes and the time response.

## Functions
| File | Does |
|---|---|
| `MDOFVibrationGUI.m` | The app: tables for mass, damping, stiffness, force and initial conditions, plots of every DOF |
| `modalAnalysis.m` | Natural frequencies (Hz, rad/s) and mode shapes from the eigenproblem K·φ = ω²·M·φ |
| `solveUndamped.m` | Free undamped response |
| `solveDamped.m` | Free damped response |
| `solveForcedUndamped.m` | Harmonic forcing, no damping |
| `solveForcedDamped.m` | Harmonic forcing with damping |

Each solver returns time, displacement, velocity and acceleration for every DOF and checks the matrix sizes first.

## Run
```matlab
MDOFVibrationGUI
```
Documentation: `Mechanical_Vibration_Assignment_Documentation.docx`.

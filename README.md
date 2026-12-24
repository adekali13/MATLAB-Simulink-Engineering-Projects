# MATLAB & Simulink Engineering Projects

**Control systems · DC motor drives · Robotics · Digital image processing**

A curated portfolio of academic MATLAB/Simulink exercises from 2023, supplemented by documented, reproducible reference demonstrations prepared in 2026. These projects connect modeling and signal processing to embedded-control and firmware applications.

The repository distinguishes the supplied coursework (`original/`) from the newly prepared portfolio extensions. The figures are independently computed Python reference simulations, not screenshots of MATLAB runs or measurements from physical hardware.

## 1. DC motor modeling and cascaded control

[Open the motor-control project](motor-control/)

A permanent-magnet DC motor model combines armature dynamics and rotor dynamics. The controller uses an outer proportional-integral (PI) speed loop and an inner hysteresis current loop. The standalone example adds discrete-time integration, current-reference saturation and conditional anti-windup.

![Independent DC motor drive reference: speed tracking, current and load torque](docs/motor-reference.png)

**Reference scenario:** accelerate to +100 rad/s, apply a 1.6 N·m load, remove the load, and reverse to −80 rad/s. The independent exact-discretization reference tracks both setpoints. It measures a peak armature current of about 20.59 A; the 20 A threshold limits the *reference*, not instantaneous current. The switching model is idealized, not a deployable motor-driver design.

| Supplied parameter | Value |
| --- | ---: |
| Armature resistance | 2 Ω |
| Armature inductance | 5.2 mH |
| Rotor inertia | 1.5 × 10⁻⁴ kg·m² |
| Viscous friction | 0.001 N·m·s/rad |
| Torque and back-EMF constants (SI) | 0.1 |
| PI gains | Kp = 1.2, Ki = 300 |
| Reference saturation | ±20 A |
| Hysteresis band | ±0.5 A |
| Ideal relay voltage | ±60 V |

## 2. Robot kinematics and trajectory planning

[Open the robotics project](robotics/)

Forward kinematics through homogeneous transformations, planar two-revolute-joint (2R) geometry, analytic Jacobian and smooth quintic joint trajectories. A separate supplied six-axis exercise uses the Peter Corke Robotics Toolbox.

![Robot end-effector trajectory and joint angles](docs/robot-reference.png)

The independent homogeneous-transform check moves the end effector from (0.60, 0.00) m to (0.40, 0.20) m. A finite-difference check of the Cartesian Jacobian has a maximum absolute discrepancy of approximately 5.1 × 10⁻¹¹ at the reference pose.

## 3. Digital image processing

[Open the image-processing project](image-processing/)

Reproducible 8-bit grayscale processing: min–max contrast stretching, histogram extraction, cumulative-distribution-based histogram equalization, and intensity inversion. The new implementation operates on a synthetic, low-contrast pattern and requires no bundled external photographic asset.

![Original, contrast-stretched, histogram-equalized and inverted grayscale images, with histograms](docs/image-reference.png)

Contrast stretching expands the synthetic image's intensity range from 75–150 to 0–255. The reference harness also verifies all transformations using a four-pixel test image and checks the constant-image edge case.

## Run the portfolio demos

The new MATLAB functions are self-contained and require base MATLAB; they do not need Simulink, Image Processing Toolbox or Robotics Toolbox. From the repository root:

```matlab
addpath('motor-control','robotics','image-processing','tests');
simulate_dc_motor(true);
demo_planar_robot(true);
demo_image_processing(true);
run_checks();
```

The MATLAB checks are provided for local execution but were **not run in MATLAB or Octave** in the preparation environment. The independent Python reference was executed successfully:

```sh
python -m pip install -r requirements.txt
python tests/reference_checks.py
```

The Python program generates the three figures and asserts numerical reference results. Its motor plant uses exact zero-order-hold discretization, unlike the MATLAB forward-Euler example. Neither implementation has been validated on a real motor.

## Source and scope

- `motor-control/original/`: supplied motor parameter scripts and two model files saved in Simulink R2016a. Their model diagrams and variable dependencies were inspected statically; simulation was not re-run. Models with an identified third-party creator were excluded pending redistribution permission.
- `robotics/original/`: supplied Denavit–Hartenberg helper, 2R visualization and six-axis trajectory exercise. Some legacy exercises depend on toolboxes.
- `image-processing/original/`: supplied contrast, equalization and inversion exercises. These legacy files are included for historical context; use the new functions for reliable input handling.
- `tests/`: newly prepared MATLAB checks and independent Python numerical reference.
- `docs/`: generated numerical plots.

This is a modeling and software-validation portfolio, not a claim of a manufactured drive, hardware deployment, or real-world performance. Caches, autosaves, incomplete neural-network/fuzzy-logic exercises, and data with undocumented provenance were left out.

**Academic portfolio:** Aymen Dekali — Electronics and Embedded Systems.

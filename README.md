# Yamaha-YK220x-SCARA-Inverse-Kinematics-Trajectory-Simulation-in-MATLAB-CoppeliaSim
 Yamaha YK220x SCARA: Inverse Kinematics &amp; Trajectory Simulation in MATLAB &amp; CoppeliaSim

 # Yamaha YK220x SCARA: Kinematics, Trajectory Planning & Digital Twin

**Inverse Kinematics, Cubic Spline Trajectory Generation, and CoppeliaSim Validation**

![MATLAB](https://shields.io)
![CoppeliaSim](https://shields.io)

*MECH 370: Robotics 1 | Embry-Riddle Aeronautical University – Prescott (Fall 2026)*  
**Author:** Andreca Garcia | **Instructor:** Dr. Mehran Andalibi

---

## Overview

This repository contains a complete kinematics, trajectory planning, and simulation pipeline for the **4-DOF Yamaha YK220x SCARA** manipulator. Starting from raw CAD `.STL` geometry, the workflow progresses from analytical forward and inverse kinematics and multi-waypoint cubic spline generation in **MATLAB** to a custom-built, translucent digital twin in **CoppeliaSim**, achieving machine-precision tracking accuracy across a 24-second, 241-sample trajectory.

### Key Features
* **Analytical Inverse Kinematics:** Solves for both elbow-up and elbow-down configurations with \(\pm\pi\) angular wrapping and minimum-displacement branch selection.
* **Multi-Waypoint Trajectory Generation:** Connects 24 task-space waypoints \((x, y, z, \psi)\) using 24 zero-velocity-boundary cubic polynomial splines sampled at \(10\text{ Hz}\) (\(0.1\text{ s}\)).
* **Multi-View MATLAB Animation:** Renders synchronized 3D isometric, top-down, and over-the-shoulder views of the manipulator executing the planned path.
* **CoppeliaSim Digital Twin & Validation:** Reconstructs the SCARA kinematic chain in CoppeliaSim with translucent links and height-aware path tracing, matching theoretical MATLAB positions with an RMSE of **\(4.08 \times 10^{-16}\text{ m}\)**.

---

## Simulations & Visuals

| MATLAB 3-View Trajectory Animation | CoppeliaSim Translucent Digital Twin |
| :---: | :---: |
| ![MATLAB Animation](docs/matlab_animation.png) | ![CoppeliaSim Simulation](docs/coppeliasim_sim.png) |
| *Synchronized isometric, top-down, and workspace views* | *Color-coded joints with ground-contact path tracing* |

---

## Project Pipeline

### 1. 3D STL Kinematic Visualization (`Part_1.m`, `drawYK220x.m`)
* Imports `Yk220x_Base.STL` through `Yk220x_Link3.STL` via `stlread.m` and applies homogeneous transformation matrices.
* Includes an interactive Command Window interface with joint-limit range warnings (\(\theta_1 \in [-120^\circ, 120^\circ]\), \(\theta_2 \in [-140^\circ, 140^\circ]\), \(\theta_3 \in [-360^\circ, 360^\circ]\), \(d \in [0, 0.100\text{ m}]\)).

### 2. Analytical Inverse Kinematics (`Part_2.m`, `inverseYK220x.m`)
* Computes all valid joint vectors \([\theta_1, \theta_2, \theta_4, d_3]\) for a target Cartesian position \((x, y, z)\) and end-effector yaw (\(\psi\)), returning `NaN` for unreachable poses.
* Visualizes elbow-up vs. elbow-down configurations in 3D and top-down subplots.

### 3. Cubic Polynomial Trajectory Generator (`Part_3.m`, `cubicPolynomial.m`)
* Solves the \(4 \times 4\) boundary-condition linear system for \(r(t) = a + bt + ct^2 + dt^3\) given initial and final times, positions, and velocities.

### 4. Task-Space Trajectory Planning (`Part_4.m`)
* Generates **24 cubic spline segments** across **24 waypoints** over \(24\text{ seconds}\) (\(241\) total samples at \(\Delta t = 0.1\text{ s}\)) with zero velocity at each waypoint.
* Outputs time-history subplots \((x, y, z, \psi)\) and a 3D task-space path saved to `Part4_Trajectory.mat`.

### 5. Continuous Joint-Space Conversion (`Part_5.m`)
* Maps all \(241\) task-space samples into joint space (`Part5_JointTrajectory.mat`).
* Eliminates configuration flipping and \(\pm\pi\) discontinuities by selecting the IK branch with the smallest Euclidean joint-space step from the previous sample.

### 6. Multi-View MATLAB Animation (`Part_6.m`)
* Animates the manipulator through all \(241\) configurations across three simultaneous camera perspectives while plotting the 3D end-effector trace.

### 7. CoppeliaSim Simulation & Validation (`Part_7_Export.m`, `YK220x_Simulation.ttt`, `Part_7_Validation.m`)
* Exports joint trajectories and theoretical poses to `YK220x_Trajectory.csv`.
* Executes the trajectory in CoppeliaSim with custom link transparency and height-aware trace coloring (solid blue near the work surface, translucent when lifted).
* Logs simulated end-effector coordinates to `CoppeliaSim_Validation.csv` for quantitative error analysis against MATLAB.

---

## Validation Results

Comparing all **241 trajectory samples** between the theoretical MATLAB model and the CoppeliaSim simulation:

| Metric | Value (Meters) | Value (Millimeters) |
| :--- | :---: | :---: |
| **Maximum 3D Position Error** | \(9.6006 \times 10^{-16}\text{ m}\) | \(0.0000\text{ mm}\) |
| **Mean 3D Position Error** | \(3.5469 \times 10^{-16}\text{ m}\) | \(0.0000\text{ mm}\) |
| **3D Root Mean Square Error (RMSE)** | \(4.0839 \times 10^{-16}\text{ m}\) | \(0.0000\text{ mm}\) |

---

## Repository Structure

All `.m` scripts and `.STL` assets reside in the root directory so MATLAB can resolve dependencies directly without path configuration:

```text
├── Yk220x_Base.STL
├── Yk220x_Link1.STL
├── Yk220x_Link2.STL
├── Yk220x_Link3.STL
├── stlread.m
├── drawYK220x.m
├── inverseYK220x.m
├── cubicPolynomial.m
├── Part_1.m                     # Interactive 3D robot visualizer
├── Part_2.m                     # IK solver & elbow-up/down comparison
├── Part_3.m                     # Cubic spline unit test
├── Part_4.m                     # 24-waypoint task-space trajectory
├── Part_5.m                     # Continuous joint-space conversion
├── Part_6.m                     # 3-view MATLAB trajectory animation
├── Part_7_Export.m              # Trajectory exporter for CoppeliaSim
├── Part_7_Validation.m          # Error metrics & path comparison plots
├── Part4_Trajectory.mat
├── Part5_JointTrajectory.mat
├── YK220x_Trajectory.csv
├── CoppeliaSim_Validation.csv
├── YK220x_Simulation.ttt        # Assembled SCARA scene & Lua control script
└── README.md
```

---

## How to Run

### Prerequisites
* **MATLAB**
* **CoppeliaSim** (Edu or Pro)

### Execution Order
1. **Clone the repository** and set the root folder as your active MATLAB working directory.
2. **Run Parts 1–6 sequentially** in MATLAB:
   ```matlab
   Part_1   % Interactive forward kinematics visualization
   Part_2   % Inverse kinematics verification
   Part_3   % Cubic polynomial test
   Part_4   % Generates Part4_Trajectory.mat
   Part_5   % Generates Part5_JointTrajectory.mat
   Part_6   % Plays the 3-view MATLAB animation
   ```
3. **Export for CoppeliaSim:**
   ```matlab
   Part_7_Export  % Generates YK220x_Trajectory.csv
   ```
4. **Simulate in CoppeliaSim:**
   * Open `YK220x_Simulation.ttt` in CoppeliaSim.
   * Verify the CSV path inside the scene script points to `YK220x_Trajectory.csv`, then press **Play** to run the simulation and generate `CoppeliaSim_Validation.csv`.
5. **Validate Results:**
   ```matlab
   Part_7_Validation  % Plots 3D path overlay & tracking error metrics
   ```


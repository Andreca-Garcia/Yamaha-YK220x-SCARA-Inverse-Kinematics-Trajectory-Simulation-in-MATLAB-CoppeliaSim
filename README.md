# Yamaha YK220x SCARA — Kinematics, Trajectory Planning & Digital Twin

![MATLAB](https://shields.io)
![CoppeliaSim](https://shields.io)
![DOF](https://shields.io)
![Tracking RMSE](https://shields.io)

**Analytical Inverse Kinematics, Cubic Spline Trajectory Generation, and CoppeliaSim Validation**  
*MECH 370: Robotics 1 — Embry-Riddle Aeronautical University, Prescott (Fall 2026)*  
**Author:** Andreca Garcia | **Instructor:** Dr. Mehran Andalibi

---

## Overview

This project implements an end-to-end kinematics, motion planning, and simulation pipeline for the **Yamaha YK220x 4-DOF SCARA** manipulator. Starting from raw `.STL` CAD geometry, the system computes analytical forward and inverse kinematics, plans smooth multi-waypoint cubic spline trajectories in **MATLAB**, and validates joint-space execution inside a custom **CoppeliaSim** digital twin.

### System Architecture

```mermaid
flowchart LR
    A[CAD STL Meshes] --> B[FK & Visualization<br/>drawYK220x.m]
    C[24 Task Waypoints<br/>x, y, z, ψ] --> D[Cubic Spline Planner<br/>Part_4.m]
    D --> E[Analytical IK Solver<br/>inverseYK220x.m]
    E --> F[Continuous Joint Path<br/>Part_5.m]
    F --> G[3-View MATLAB Animation<br/>Part_6.m]
    F --> H[CSV Export<br/>Part_7_Export.m]
    H --> I[CoppeliaSim Digital Twin<br/>YK220x_Simulation.ttt]
    I --> J[Error Validation<br/>Part_7_Validation.m]
```

---

## Robot Specifications & Joint Limits

| Joint | Type | Variable | Operating Range | Link Offset / Length |
| :--- | :--- | :---: | :---: | :---: |
| **Joint 1** | Revolute (Base) | \(\theta_1\) | \([-120^\circ,\ 120^\circ]\) | \(z_0 = 0.149\text{ m}\) |
| **Joint 2** | Revolute (Elbow) | \(\theta_2\) | \([-140^\circ,\ 140^\circ]\) | \(L_1 = 0.111\text{ m},\ \Delta z = 0.022\text{ m}\) |
| **Joint 3** | Prismatic (Quill) | \(d_3\) | \([0.000,\ 0.100\text{ m}]\) | \(L_2 = 0.109\text{ m},\ z_{\text{offset}} = -0.039\text{ m}\) |
| **Joint 4** | Revolute (Wrist) | \(\theta_4\) | \([-360^\circ,\ 360^\circ]\) | \(z_{\text{tool}} = -0.027\text{ m}\) |

---

## Validation Metrics (MATLAB vs. CoppeliaSim)

Across a **24.0-second** trajectory sampled at **10 Hz** (**241 discrete poses**), the CoppeliaSim digital twin reproduces the analytical MATLAB end-effector path to floating-point precision:

| Error Metric | Meters (\(\text{m}\)) | Millimeters (\(\text{mm}\)) |
| :--- | :---: | :---: |
| **Maximum 3D Position Error** | \(9.6006 \times 10^{-16}\) | \(0.0000\) |
| **Mean 3D Position Error** | \(3.5469 \times 10^{-16}\) | \(0.0000\) |
| **3D Root Mean Square Error (RMSE)** | \(4.0839 \times 10^{-16}\) | \(0.0000\) |

---

## Implementation Breakdown

<details>
<summary><b>Part 1 — 3D STL Kinematic Visualization</b> (<code>Part_1.m</code>, <code>drawYK220x.m</code>)</summary>
<br>

* Loads `Yk220x_Base.STL` through `Yk220x_Link3.STL` via `stlread.m` and applies sequential homogeneous transformations (`trans`, `rotz`).
* Provides an interactive Command Window prompt for testing joint configurations with automated out-of-range warnings.
</details>

<details>
<summary><b>Part 2 — Analytical Inverse Kinematics</b> (<code>Part_2.m</code>, <code>inverseYK220x.m</code>)</summary>
<br>

* Solves for both **elbow-up** and **elbow-down** joint vectors \([\theta_1, \theta_2, \theta_4, d_3]\) given target \((x, y, z, \psi)\), returning `NaN` for unreachable poses.
* Verified against forward kinematics with position error \(< 1.4 \times 10^{-17}\text{ m}\) and orientation error \(\approx 5.55 \times 10^{-17}\text{ rad}\).
* Renders 3D and top-down subplot comparisons of both IK branches.
</details>

<details>
<summary><b>Part 3 — Cubic Polynomial Trajectory Solver</b> (<code>Part_3.m</code>, <code>cubicPolynomial.m</code>)</summary>
<br>

* Solves the \(4 \times 4\) linear boundary-value system for \(r(t) = a + bt + ct^2 + dt^3\) given \((t_a, r_a, \dot{r}_a)\) and \((t_b, r_b, \dot{r}_b)\).
</details>

<details>
<summary><b>Part 4 — Task-Space Spline Trajectory</b> (<code>Part_4.m</code>)</summary>
<br>

* Connects **24 task-space waypoints** using **24 cubic spline segments** with zero start/end velocities at each waypoint.
* Samples at \(\Delta t = 0.1\text{ s}\) (\(241\) total points) and saves time-series coordinates to `Part4_Trajectory.mat`.
</details>

<details>
<summary><b>Part 5 — Continuous Joint-Space Conversion</b> (<code>Part_5.m</code>)</summary>
<br>

* Converts all \(241\) task-space samples into joint space (`Part5_JointTrajectory.mat`).
* Prevents elbow flipping and \(\pm\pi\) wrap-around jumps by selecting the IK branch that minimizes Euclidean joint displacement from step \(k-1\).
</details>

<details>
<summary><b>Part 6 — Multi-View MATLAB Animation</b> (<code>Part_6.m</code>)</summary>
<br>

* Animates the manipulator across three synchronized camera perspectives (**3D Front-Isometric**, **Top-Down**, and **Over-the-Shoulder**) overlaid on the 3D task-space path.
</details>

<details>
<summary><b>Part 7 — CoppeliaSim Digital Twin & Validation</b> (<code>Part_7_Export.m</code>, <code>YK220x_Simulation.ttt</code>, <code>Part_7_Validation.m</code>)</summary>
<br>

* Exports joint commands and theoretical coordinates to `YK220x_Trajectory.csv`.
* Drives a custom-assembled SCARA model in CoppeliaSim featuring translucent links for internal joint visibility and dynamic trace opacity (solid blue near the work surface, translucent when lifted).
* Logs simulated end-effector coordinates to `CoppeliaSim_Validation.csv` and computes 3D error metrics against MATLAB.
</details>

---

## Repository Files

All scripts and `.STL` meshes are kept in the root directory so MATLAB resolves dependencies out of the box:

```text
.
├── Yk220x_Base.STL              # Robot CAD geometry
├── Yk220x_Link1.STL
├── Yk220x_Link2.STL
├── Yk220x_Link3.STL
├── stlread.m                    # STL mesh importer
├── drawYK220x.m                 # Forward kinematics 3D renderer
├── inverseYK220x.m              # Analytical IK solver (elbow-up & elbow-down)
├── cubicPolynomial.m            # Cubic spline coefficient solver
├── Part_1.m                     # Interactive joint visualizer
├── Part_2.m                     # IK verification & branch comparison plots
├── Part_3.m                     # Cubic polynomial unit test
├── Part_4.m                     # 24-waypoint task-space trajectory generator
├── Part_5.m                     # Continuous joint-space trajectory conversion
├── Part_6.m                     # 3-view MATLAB trajectory animation
├── Part_7_Export.m              # Trajectory exporter for CoppeliaSim
├── Part_7_Validation.m          # CoppeliaSim vs. MATLAB error analysis
├── Part4_Trajectory.mat         # Generated task-space trajectory
├── Part5_JointTrajectory.mat    # Generated joint-space trajectory
├── YK220x_Trajectory.csv        # Exported trajectory for CoppeliaSim
├── CoppeliaSim_Validation.csv   # Recorded simulation ground-truth data
├── YK220x_Simulation.ttt        # CoppeliaSim scene & control script
└── README.md
```

---

## Quick Start

1. **Clone the repository** and open the root directory in **MATLAB**.
2. **Run Parts 1–6** in order to generate trajectories and view the MATLAB animation:
   ```matlab
   Part_1; Part_2; Part_3;
   Part_4;          % Saves Part4_Trajectory.mat
   Part_5;          % Saves Part5_JointTrajectory.mat
   Part_6;          % Runs 3-view MATLAB animation
   ```
3. **Export data and run CoppeliaSim:**
   ```matlab
   Part_7_Export;   % Generates YK220x_Trajectory.csv
   ```
   Open `YK220x_Simulation.ttt` in **CoppeliaSim**, confirm the CSV path inside the scene script, and press **Play** to generate `CoppeliaSim_Validation.csv`.
4. **Run final validation:**
   ```matlab
   Part_7_Validation;
   ```

# Robot kinematics and trajectory planning

- Two planar revolute joints, link lengths 0.2 m and 0.4 m from the supplied exercise.
- Forward kinematics: x = a1 cos(q1) + a2 cos(q1+q2), y = a1 sin(q1) + a2 sin(q1+q2).
- Cartesian velocity: v = J(q) qdot, where J is the analytic Jacobian.
- Quintic joint interpolation with zero endpoint velocities and accelerations.

Run `demo_planar_robot(true)` after adding this directory to the MATLAB path.

![Independent reference](../docs/robot-reference.png)

The original folder includes the supplied DH transformation function (MGD.m), a fixed-pose 2R illustration (tp1robo.m), and a six-axis example (tp02robo.m) requiring Peter Corke's Robotics Toolbox and its Link, SerialLink and jtraj functions. The new 2R demo has no toolbox dependency. Incomplete or inconsistent symbolic Jacobian scripts were omitted rather than advertised as working solutions.

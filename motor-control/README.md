# DC motor drive and closed-loop control

The supplied TP3 coursework includes motor parameter sets and Simulink models. The standalone `simulate_dc_motor.m` is a newly prepared portable demonstration based on the **parametre.m** values; the original PAR.m uses a slightly different inertia (1.4 × 10⁻⁴ kg·m²).

## Plant and control

The electrical and mechanical state equations are:

- L di/dt = v − R i − Kω
- J dω/dt = K i − Bω − T_load

The speed error drives a PI controller with a limited current command. Conditional integration reduces integral wind-up. A two-state hysteresis controller switches the ideal armature voltage between ±60 V. The plant is updated every 20 µs using forward Euler. This is an illustrative discrete-time control loop, not real inverter firmware.

```mermaid
flowchart LR
    S[Speed reference] --> E[Speed error]
    E --> P[PI and current reference limit]
    P --> I[Current error]
    I --> H[Hysteresis comparator]
    H --> M[DC motor plant]
    M --> O[Speed]
    O --> E
    M --> C[Armature current]
    C --> I
    L[Load torque] --> M
```

The Python reference uses an exact discrete-time state transition instead of Euler to check the plant independently. Its load/reversal results are illustrated below.

![Reference response](../docs/motor-reference.png)

## Run

From the repository root, add this directory to the MATLAB path and call `simulate_dc_motor(true)`. The optional return structure exposes time, reference, speed, current, current reference, voltage and load torque.

**Original models:** MDC.slx and PIMCD.slx (R2016a) contain nested motor subsystems with integrators, gains and load/current signals. Their saved gain expressions use aliases R, L, B, Kt and Kv in addition to J, whereas the supplied parameter scripts use Ra, La, Bm and K. A compatible workspace would need the appropriate aliases (R=Ra, L=La, B=Bm, Kt=K, Kv=K). The archived diagrams are not guaranteed to be complete or runnable; inspect their inputs and configuration in Simulink before using them.

Four other files in the archive, including dcmotspdb.slx, listed a third-party creator and are not redistributed. The independent demonstration above was added specifically to avoid relying on those models. The two retained model files are unmodified supplied materials, not asserted to be independently authored by the portfolio owner.

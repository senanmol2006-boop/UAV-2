# Day 8: Ideal Vertical UAV Plant

> Modelling the altitude dynamics of a UAV as a point mass: physical model, state-space form, analytical response, and transfer function.

## Contents

1. [Physical model](#1-physical-model)
2. [Thrust deviation](#2-thrust-deviation)
3. [State-space representation](#3-state-space-representation)
4. [Constant-input solution](#4-constant-input-solution)
5. [Worked example](#5-worked-example)
6. [Continuity at a force step](#6-continuity-at-a-force-step)
7. [Transfer function](#7-transfer-function)
8. [Exercises and answers](#8-exercises-and-answers)
9. [Key reminders](#9-key-reminders)

---

## 1. Physical model

Take upward as the positive vertical direction. The UAV has upward thrust $T$ and downward weight $mg$.

Newton's second law:

$$
T - mg = m\ddot z
$$

Let $z$ be altitude and $v = \dot z$ be vertical velocity. Then

$$
m\dot v = T - mg
$$

At hover, acceleration is zero, so

$$
T_0 = mg
$$

For $m = 2\ \mathrm{kg}$ and $g = 9.81\ \mathrm{m/s^2}$:

$$
T_0 = 19.62\ \mathrm{N}
$$

## 2. Thrust deviation

Define the thrust increment relative to hover:

$$
u = T - T_0, \qquad T = T_0 + u
$$

Substitute into the force equation:

$$
m\dot v = T_0 + u - mg
$$

Since $T_0 = mg$, the hover terms cancel:

$$
\boxed{m\dot v = u}, \qquad \boxed{\dot v = \frac{u}{m}}
$$

Also,

$$
\boxed{\dot z = v}
$$

**Interpretation**

| Input | Meaning |
|---|---|
| $u = 0$ | Thrust equals hover thrust; acceleration is zero |
| $u > 0$ | Upward acceleration |
| $u < 0$ | Downward acceleration (provided total thrust remains physically nonnegative) |

> **Note:** Zero thrust increment does **not** imply zero velocity. It means velocity stays constant in this ideal model.

## 3. State-space representation

Choose the states $x_1 = z$ and $x_2 = v$. Then

$$
\dot x_1 = x_2, \qquad \dot x_2 = \frac{u}{m}
$$

In matrix form, $\dot x = Ax + Bu$ with

$$
A = \begin{bmatrix} 0 & 1 \\ 0 & 0 \end{bmatrix}, \qquad
B = \begin{bmatrix} 0 \\ 1/m \end{bmatrix}
$$

With altitude as the output, $y = Cx + Du$ where

$$
C = \begin{bmatrix} 1 & 0 \end{bmatrix}, \qquad D = 0
$$

For $m = 2\ \mathrm{kg}$, $B = \begin{bmatrix} 0 & 0.5 \end{bmatrix}^T$.

## 4. Constant-input solution

For a constant thrust increment $u = U$:

$$
\dot v = \frac{U}{m}
$$

Integrating from initial velocity $v_i$:

$$
\boxed{v(t) = v_i + \frac{Ut}{m}}
$$

Integrating $\dot z = v$:

$$
\boxed{z(t) = z_i + v_i t + \frac{Ut^2}{2m}}
$$

Acceleration is constant, velocity changes linearly, and altitude changes quadratically.

### Input step delayed until $t_s$

If the increment is applied at $t_s$, define the elapsed time

$$
b = \max(t - t_s,\ 0)
$$

Then

$$
v(t) = v_i + \frac{Ub}{m}, \qquad
z(t) = z_i + v_i b + \frac{Ub^2}{2m}
$$

## 5. Worked example

**Given**

- $m = 2\ \mathrm{kg}$
- $g = 9.81\ \mathrm{m/s^2}$
- $z_i = 0$, $v_i = 0$
- $U = 0.4\ \mathrm{N}$
- $t_s = 1\ \mathrm{s}$

Total thrust after the step:

$$
T = T_0 + U = 19.62 + 0.4 = 20.02\ \mathrm{N}
$$

Acceleration after the step:

$$
a = \frac{U}{m} = \frac{0.4}{2} = 0.2\ \mathrm{m/s^2}
$$

**At $t = 3\ \mathrm{s}$**, elapsed time is $b = 3 - 1 = 2\ \mathrm{s}$:

$$
v(3) = 0.2(2) = 0.4\ \mathrm{m/s}, \qquad
z(3) = \tfrac{1}{2}(0.2)(2^2) = 0.4\ \mathrm{m}
$$

**At $t = 6\ \mathrm{s}$**, elapsed time is $b = 6 - 1 = 5\ \mathrm{s}$:

$$
v(6) = 0.2(5) = 1.0\ \mathrm{m/s}, \qquad
z(6) = \tfrac{1}{2}(0.2)(5^2) = 2.5\ \mathrm{m}
$$

| Time (s) | Elapsed time after step (s) | Velocity (m/s) | Altitude (m) |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 |
| 3 | 2 | 0.4 | 0.4 |
| 6 | 5 | 1.0 | 2.5 |

At 6 s the UAV is still climbing at 1 m/s; it has not reached a new hover.

## 6. Continuity at a force step

A finite step in thrust can make acceleration change instantaneously. It does not make velocity or altitude change instantaneously.

| Quantity | Behaviour at a thrust step |
|---|---|
| Thrust | May jump |
| Acceleration | May jump |
| Velocity | Continuous |
| Altitude | Continuous |

Velocity is the integral of acceleration, and altitude is the integral of velocity.

## 7. Transfer function

With zero initial conditions, take the Laplace transform of the equations:

$$
sV(s) = \frac{U(s)}{m}, \qquad sZ(s) = V(s)
$$

Therefore,

$$
\boxed{\frac{Z(s)}{U(s)} = \frac{1}{ms^2}}
$$

For $m = 2\ \mathrm{kg}$, $Z(s)/U(s) = 1/(2s^2)$. The two poles at the origin correspond to the two integrations (acceleration to velocity, then velocity to altitude).

## 8. Exercises and answers

### Exercise 1

**Find the total thrust for an acceleration of $-0.3\ \mathrm{m/s^2}$, with $m = 2\ \mathrm{kg}$.**

$$
u = ma = 2(-0.3) = -0.6\ \mathrm{N}
$$

$$
T = T_0 + u = 19.62 - 0.6 = \boxed{19.02\ \mathrm{N}}
$$

### Exercise 2

**Given $v_0 = -0.2\ \mathrm{m/s}$, $z_0 = 1\ \mathrm{m}$, and $u = 0$, find the state after 2 s.**

Since $u = 0$, acceleration is zero and velocity remains constant:

$$
v(2) = \boxed{-0.2\ \mathrm{m/s}}
$$

$$
z(2) = 1 + (-0.2)(2) = \boxed{0.6\ \mathrm{m}}
$$

### Exercise 3

**What happens if total hover thrust is incorrectly supplied to the deviation model?**

The deviation model expects $u = T - T_0$, not the total thrust $T$. If $u = 19.62\ \mathrm{N}$ is used by mistake:

$$
\dot v = \frac{19.62}{2} = \boxed{9.81\ \mathrm{m/s^2}}
$$

This wrongly treats hover thrust as an additional force. At hover, the correct deviation input is $u = 0$.

## 9. Key reminders

- Hover thrust: $T_0 = mg$.
- Deviation input: $u = T - T_0$.
- Use $u$, not $T$, in the deviation model.
- $u = 0$ means zero acceleration, not necessarily zero velocity.
- Delayed-step calculations use the elapsed time $b = \max(t - t_s,\ 0)$.
- The ideal plant has no drag, actuator dynamics, thrust saturation, or attitude dynamics.

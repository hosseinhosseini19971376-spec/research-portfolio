# Resilient Model Predictive Control of Cyber-Physical Systems Under DoS Attacks

## Project overview

Networked cyber-physical systems depend on measurement and communication channels to update their controllers. A denial-of-service (DoS) attack can interrupt these channels and cause the controller to operate with missing or outdated measurements.

This project studies observer-based resilient predictive control. A model of the communication interruption is combined with an output predictor so that the controller can estimate the system output and continue making control decisions during periods of missing data.

The implementation compares three control approaches:

- linear-quadratic regulation (LQR);
- state-space model predictive control (MPC); and
- MPC using Laguerre functions.

The examples cover single-system regulation and distributed multi-agent coordination.

## Control framework

The general workflow is:

1. model the plant and its sampled measurement channel;
2. represent the DoS intervals and the resulting loss of measurement packets;
3. use an observer and output predictor to estimate unavailable measurements;
4. compute control actions using LQR, state-space MPC, or Laguerre MPC; and
5. compare state trajectories, tracking or consensus errors, and control signals across the scenarios.

The three controllers provide alternative optimization structures. Their relative behavior depends on the plant, prediction horizon, weighting matrices, communication pattern, and available input data.

## Application cases

| Application | Control objective | Main quantities examined |
|---|---|---|
| Single and interconnected UPS units | Maintain regulation during measurement loss | State trajectories, regulation error, and control effort |
| Linear microgrid | Stabilize voltage and coordinate distributed units | Voltage regulation and multi-agent consensus |
| Six DC-motor-driven single-link manipulators | Maintain leader–follower tracking over a network | Agent trajectories and tracking/consensus error |

## Simulation package

The [simulation bundle](source/original-simulation-bundle.zip) contains:

- 11 Simulink models;
- 3 MATLAB scripts; and
- 5 PDF plots covering the UPS, microgrid, and manipulator cases.

The models were saved in MATLAB/Simulink R2018b format. See the [simulation asset guide](SIMULATION_ASSETS.md) for the model groups, scripts, result files, and workspace dependencies.

## Running the simulations

The archive contains multiple independent models. Do not assume that opening a model alone initializes every required variable.

Before running a case:

1. extract the archive while preserving its folder structure;
2. open the relevant model and inspect its From Workspace blocks;
3. prepare the required `simulink_input` and/or `tuvar` signals;
4. confirm that the initialization script for that case defines the matrices and controller parameters used by the model; and
5. run the model and inspect its logged states, errors, and control signals.

Ten models refer to `simulink_input` and/or `tuvar`, but a separate dataset containing these workspace signals is not included. The UPS and microgrid scripts have parameter-initialization sections that are commented out; their active sections read attack and logged-output signals for plotting. The manipulator initialization script defines model matrices and controller parameters but does not define all From Workspace input signals.

## Limitations and validation status

The archive provides the simulation models and result plots, but the missing workspace input dataset means that the full set of simulations is not immediately reproducible without preparing the required signals. The repository does not include a new execution log or independent numerical benchmark for this documentation revision. Comparative performance claims should be made only after running the cases with consistent initial conditions, attack schedules, prediction settings, and cost definitions.

## Selected reference

Longjie Zhang, Yong Chen, and Meng Li, “Resilient Predictive Control for Cyber–Physical Systems Under Denial-of-Service Attacks,” *IEEE Transactions on Circuits and Systems II: Express Briefs*, 69(1), 144–148 (2021).

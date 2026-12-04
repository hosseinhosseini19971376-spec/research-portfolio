# Resilient Consensus Control of Multi-Agent Systems Under DoS Communication Attacks

## Project overview

A multi-agent system reaches consensus when its agents coordinate their states through a communication network. A denial-of-service (DoS) event can interrupt the exchange of measurements or observer information, preventing agents from using current neighbor data. This project studies distributed state estimation and resilient consensus control under communication interruptions.

The included MATLAB/Simulink study considers six agents with four-state linear dynamics. A directed communication graph describes which agents can exchange information. The observer uses the available network information to reconstruct agent states and support distributed control.

## System and control structure

The model contains:

- homogeneous linear agent dynamics;
- a directed communication topology represented through its graph Laplacian;
- a distributed observer using neighbor information;
- communication interruption scenarios represented by changes in selected graph connections; and
- a resilient design intended to recover useful state estimates and consensus behavior after interruptions.

The study assumes homogeneous agents, does not include plant-parameter uncertainty, and places restrictions on the timing and pattern of communication interruptions. These assumptions define the scope of the simulation and should be considered when interpreting its behavior.

## Simulation scenarios

### 1. Nominal communication

The nominal model shows the agents starting from different initial conditions and approaching a common response.

![Nominal state trajectories and error signals](figures/baseline.png)

[Open the nominal model](models/withoutDOS.slx)

### 2. Communication interruption without resilient compensation

The interruption scenario changes the communication topology during the simulation. The plotted baseline response contains very large numerical excursions around iteration 5. The axis multipliers are important: the plot indicates numerical divergence in this run and should not be interpreted as a physically meaningful peak value.

![State and error trajectories under interrupted communication](figures/interruption.png)

[Open the interruption model](models/withDOS.slx)

### 3. Resilient observer and control

The resilient case shows a transient during the interruption sequence, followed by regrouping of the state trajectories and decay of the plotted error signals over the remaining simulation interval.

The baseline and resilient plots use different vertical scales. Their visual line heights alone are therefore not a quantitative measure of improvement.

![State trajectories and error signals for the resilient case](figures/resilient.png)

[Open the resilient model](models/RESILIENT.slx)

## Repository contents and execution

- `models/withoutDOS.slx` — nominal communication case.
- `models/withDOS.slx` — communication interruption case.
- `models/RESILIENT.slx` — resilient observer/control case.
- `figures/` — state trajectories and error plots.

The models use the MATLAB/Simulink R2018b file format. The repository does not include a separate initialization script or a dataset for all From Workspace inputs. Before running a model, inspect its workspace dependencies and define the required input signals in MATLAB.

## Reference

Zhiqiang Zuo, Xiong Cao, Yijing Wang, and Wentao Zhang, “Resilient Consensus of Multiagent Systems Against Denial-of-Service Attacks,” *IEEE Transactions on Systems, Man, and Cybernetics: Systems* (2021). [https://doi.org/10.1109/TSMC.2021.3051730](https://doi.org/10.1109/TSMC.2021.3051730)

## Limitations and validation status

The figures document the included simulation scenarios; they do not establish physical multi-agent deployment or universal stability under arbitrary DoS patterns. The assumptions on agent homogeneity, model uncertainty, communication topology, and interruption timing must be checked before applying the approach to another networked system. Reproduction requires a compatible MATLAB/Simulink release and any workspace inputs referenced by the models.

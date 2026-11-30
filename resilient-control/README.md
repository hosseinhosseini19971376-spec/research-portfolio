# Resilient Consensus Control in Multi-Agent Networks Under Communication Attacks

Six agents start in different states and use information from their neighbors to approach a common trajectory. In the MATLAB/Simulink experiments, communication loss sends the baseline trajectories sharply apart. With the resilient observer, the agents regroup after the interruption and the two plotted errors decay toward zero.

## What changes when a link drops?

Each agent has four states and shares the same linear dynamics. A distributed observer estimates states using the information available through a directed communication graph. Under nominal conditions, the graph contains a spanning tree. In the interruption scenarios, a switching signal changes selected entries of the graph Laplacian, so an observer can temporarily lose a neighbor's contribution even though the agent's physical dynamics continue to evolve.

The resilient design addresses this loss of information through state reconstruction and observer readjustment. The study assumes homogeneous agents, excludes plant uncertainty, and considers restrictions on interruption timing.

## Communication scenarios

### 1. Establish the nominal response

The first two panels show the agents starting on different trajectories and then approaching a common response. This is the reference behavior against which the interruption scenarios are compared.

![Nominal state trajectories and error signals over five iterations](figures/baseline.png)

[Open the baseline model](models/withoutDOS.slx)

### 2. Interrupt communication with the original design

The red intervals in the bottom panel mark the simulated interruptions. Around iteration 5, the state and error traces develop extreme excursions. Read the scientific-notation multipliers beside the vertical axes. At this scale, traces that look flat can still represent large deviations. The figure shows a numerical breakdown in this run and does not establish a physically meaningful peak magnitude.

![Large numerical excursions around iteration five under interrupted communication](figures/interruption.png)

[Open the interruption model](models/withDOS.slx)

### 3. Compare recovery with the resilient design

The resilient case still shows a visible transient around iteration 5. The state traces then regroup, and the two plotted error signals decay toward zero over the remaining iterations. The two interruption figures use different vertical scales, so line heights alone cannot quantify the improvement.

![State trajectories regroup and error signals decay following the interruption sequence](figures/resilient.png)

[Open the resilient control model](models/RESILIENT.slx)

## Simulink setup

The models use the R2018b file format, and the interruption scenarios include From Workspace inputs. The model package contains no separate initialization script or input dataset.

The control method studied in this project comes from Zhiqiang Zuo, Xiong Cao, Yijing Wang, and Wentao Zhang, “Resilient Consensus of Multiagent Systems Against Denial-of-Service Attacks.” [Research paper](https://doi.org/10.1109/TSMC.2021.3051730)

# Dynamic Modeling and Hardware-in-the-Loop Control of a Deaerator

## Project overview

A deaerator uses steam to remove dissolved gases from boiler feedwater. Its operating condition depends on the interaction between feedwater flow, steam injection, vessel pressure, and liquid inventory. Changes in demand can disturb both water level and pressure, so the control system must regulate the two variables while respecting valve and actuator limits.

This project combines a Python-based dynamic process simulator, a graphical operator interface, and an STM32 controller connected through a serial hardware-in-the-loop (HIL) link. The desktop simulator can also run without the physical controller.

## Process model

The application initializes thermodynamic properties with the `pyXSteam` steam tables. The process model uses inlet-water and steam conditions, vessel geometry, and the initial liquid-volume fraction to calculate the nominal operating point. During a simulation, it updates liquid and vapour inventories, liquid level, and pressure in response to process-flow and demand changes.

The default parameter set in the application is a simulation case, not a universal deaerator design specification.

| Parameter | Default value |
|---|---:|
| Inlet water flow | 24.04 kg/s |
| Inlet steam flow | 0.1585 kg/s |
| Inlet water temperature | 140 °C |
| Inlet steam pressure | 35 bar |
| Inlet steam temperature | 300 °C |
| Vessel diameter | 2.44 m |
| Vessel length | 4.0 m |
| Initial water-volume fraction | 75% |

## Control architecture

The control structure contains separate level and pressure loops. PI feedback is combined with feedforward compensation, valve-command limits, and anti-windup behavior. The operator interface supports setpoint changes, process disturbances, and manual/automatic valve operation.

An optional differential-evolution routine searches for PI gain values using an objective that accounts for tracking error, operating-limit violations, and changes in control effort. The optimizer is a tuning feature; its presence does not by itself establish that a globally optimal or experimentally validated controller has been obtained.

## Software and hardware architecture

- **Python process simulator and GUI:** process calculations, operator controls, plots, and standalone simulation.
- **STM32 controller:** Embedded C control loop for receiving process data and returning valve commands.
- **Serial HIL connection:** host-to-controller communication over USB-to-UART.
- **STM32 configuration:** the CubeMX project defines the target clock and USART1 interface on PA9/PA10.

The desktop HIL configuration uses 115200 baud and defaults to `COM4`; select the serial port that corresponds to the connected controller on the host computer.

## HIL communication protocol

The desktop application sends one newline-terminated command frame per update:

```text
B,lcv_mode,level_setpoint,level_measurement,pcv_mode,pressure_setpoint,pressure_measurement,lcv_manual_percent,pcv_manual_percent
```

The STM32 receives the stream as individual UART bytes, assembles a complete line, and parses the frame only after the newline delimiter. The controller returns one valve percentage at a time using the `L:<percent>` and `P:<percent>` response labels. Manual-mode percentages are included in the command frame so the desktop sliders and controller use the same requested values. Although PA0 is configured as an ADC input in the CubeMX file, the current firmware does not start ADC conversions; manual operation is therefore driven by the desktop sliders, not by a physical potentiometer.

The CubeMX timer configuration uses a 72 MHz TIM2 clock, prescaler 71, and period 19999, corresponding to a 20 ms (50 Hz) control interrupt. The PI controller integration interval is configured to 0.02 s to match that timer period.

## Run the desktop simulator

From this project directory:

```bash
python -m pip install -r requirements.txt
python python/gui25.py
```

## Run the HIL application

1. Build and flash the STM32 firmware using the supplied project and the matching STM32CubeF1 HAL/CMSIS dependencies.
2. Connect the controller to the host using a USB-to-UART interface.
3. Confirm the serial port and 115200 baud configuration.
4. Start the HIL application:

```bash
python python/stm321.py
```

The host sends operating modes, setpoints, and simulated measurements. The controller returns valve commands using the `L:` and `P:` response labels.

## Repository map

- `python/gui25.py` — standalone process simulator and GUI.
- `python/stm321.py` — HIL-enabled GUI and serial communication.
- `firmware/Core/Src/main.c` — STM32 control loop.
- `firmware/manual_dearator.ioc` — STM32CubeMX configuration.
- `firmware/controller_dearator2.rar` — embedded firmware project package.
- `figures/` — dashboard, parameter setup, and controller-tuning interface.

## Limitations and validation status

The process is simulated on the host; the HIL connection tests the interaction between that simulation and a physical controller. The repository does not establish a connection to a live industrial deaerator or prove plant-level deployment. The SCADA trip indicators are visual annunciators only: they do not implement a safety-rated interlock, stop the simulation, or command a verified safe valve state. Do not connect this prototype to operating plant equipment or treat it as a protective control system.

The host simulator and STM32 firmware have been statically reviewed and corrected for the documented pressure-unit conversion, mass-balance derivative, controller output scaling, UART frame handling, manual command transfer, and timer sample interval. The repository revision has not been built with the target STM32 toolchain, run through a Python environment, or tested on physical hardware as part of this review. The tracked `firmware/Core/Src/main.c` was updated, but the separate `firmware/controller_dearator2.rar` archive was not unpacked or regenerated; its embedded source may therefore differ from the tracked file. Synchronize the reviewed source into that project package before building or flashing it. Numerical controller-performance claims should be based on reproducible simulation logs and hardware measurements, not inferred from the GUI screenshots or source-code inspection alone.

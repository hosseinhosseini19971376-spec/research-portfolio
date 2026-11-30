# Deaerator Digital Twin and STM32 Hardware-in-the-Loop Control

**Languages:** Python and Embedded C

A Python process model simulates the level and pressure of a power-plant feedwater deaerator. In hardware-in-the-loop mode, the host sends setpoints and measurements to an STM32F103C8Tx. The embedded controller returns valve commands over UART. The same plant model can run as a standalone desktop simulation.

![SCADA dashboard with pressure, level and valve trends](figures/scada-dashboard.png)

## Process model and control

The model initializes the vessel from inlet-water and steam conditions using pyXSteam. During simulation, it tracks liquid and vapour inventories, converts liquid volume to level, and calculates the pressure response to changes in steam flow and feedwater demand. The level and pressure loops combine PI feedback with feedforward compensation, valve limits and anti-windup.

![Deaerator operating parameters](figures/parameter-setup.png)

The operator can change setpoints, apply disturbances and switch either valve between manual and automatic operation. An optional differential-evolution search tunes the PI gains against tracking error, operating-limit violations and changes in control effort.

![PI controller tuning dialog](figures/controller-tuning-prompt.png)

## Run the desktop application

From this project directory, install the Python dependencies and start the standalone simulation.

```bash
python -m pip install -r requirements.txt
python python/gui25.py
```

For hardware-in-the-loop operation, connect the STM32 over USB-to-UART, select the matching serial port in [the HIL application](python/stm321.py), and run `python python/stm321.py`. The default connection uses `COM4` at 115200 baud. The host transmits the valve modes, setpoints and measured values. The controller replies with `L:` or `P:` followed by the corresponding valve command.

## Embedded controller

The [Embedded C control loop](firmware/Core/Src/main.c) handles incoming process data, updates the selected valve command and transmits the result. The [CubeMX configuration](firmware/manual_dearator.ioc) defines the 72 MHz STM32 target and USART1 on PA9/PA10. The [firmware project](firmware/controller_dearator2.rar) contains the Keil project and OLED driver. Rebuilding it requires the matching STM32CubeF1 HAL/CMSIS dependencies.

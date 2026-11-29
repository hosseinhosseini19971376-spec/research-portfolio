# Adaptive & Resilient Control of Robotic Manipulators

This project package documents two related control topics from the supplied project report:

1. **Adaptive gravity-compensated manipulator control** — online estimation of uncertain gravity-related parameters, PD-style feedback, output-feedback design, trajectory tracking, and Lyapunov-based stability analysis.
2. **Leader–follower control under communication denial-of-service (DoS) attacks** — comparison of unprotected communication, zero-order hold, low-pass-filtered hold, and first- and second-order prediction strategies for reconstructing reference signals during communication interruptions.

## Source materials

The submitted archive contains:

- `masterslave.slx` — MATLAB/Simulink master–slave / leader–follower model.
- `resilient2.slx` — expanded resilient-control Simulink model.
- `MPC.rar` — nested MPC archive, including the manipulator MPC driver, state and inequality-constraint functions, passivity-input helper, and nonlinear MPC Simulink model.
- `Project Report.docx` — original Persian academic report.
- `res3.avi` — master–slave manipulator simulation video.
- `with_attack.avi` — simulation video for the communication-attack scenario.

## Technical scope described in the report

### Adaptive gravity compensation

The report considers robot-manipulator dynamics with inertia, Coriolis/centrifugal, gravity, and friction terms. It develops online estimation of uncertain gravity-related parameters and uses the estimate in a PD-type control structure. The report also discusses output feedback to avoid direct velocity measurement and repeated numerical differentiation, and includes trajectory-tracking analysis.

One reported trajectory is:

`q_{r1}(t) = q_{r2}(t) = -2 cos(0.2t) + 4`

The report states a link-motion bound of 6.5 degrees for this case. Exact controller gains are left to the original report to avoid transcription errors.

### Leader–follower DoS resilience

The report studies how communication interruption affects a remotely controlled follower manipulator and compares:
- unprotected communication;
- zero-order hold (ZOH);
- hold combined with a low-pass filter;
- hold with first-order prediction;
- hold with second-order prediction.

The report describes smoother signals with filtering but notes the delay introduced by filtering. It reports improvements with prediction methods, while noting that discontinuities may remain. These are qualitative conclusions from the supplied report, not an independently measured ranking.

## MATLAB / Simulink use

Open the supplied `.slx` models in a compatible MATLAB/Simulink installation. Extract `MPC.rar` with a RAR5-capable utility before inspecting its MATLAB scripts and nonlinear MPC model.

The exact MATLAB release, external toolbox requirements, and availability of all workspace variables or custom S-Functions must be checked in the target MATLAB environment. The files have not been represented as independently executed or numerically validated here.

## Attribution

**Original report authors:** Hadi Jafar-khani, Seyed Hossein Seyed Hosseini, Mohammad Hossein Shirvani  
**Advisor:** Dr. Iman Sharifi  
**Institution:** Amirkabir University of Technology (Tehran Polytechnic), Faculty of Electrical Engineering  
**Report date:** Mordad 1401 (August 2022)

---

## خلاصه فارسی

این پروژه دو موضوع مرتبط در کنترل بازوهای رباتیکی را پوشش می‌دهد: کنترل تطبیقی با تخمین برخط پارامترهای مرتبط با گرانش و کنترل رهبر–پیرو در برابر حملات منع سرویس ارتباطی. گزارش، ساختار کنترل PD تطبیقی، فیدبک خروجی، تعقیب مسیر و استدلال پایداری لیاپانوف را بررسی می‌کند. در بخش دوم، نگهدارنده مرتبه صفر، فیلتر پایین‌گذر و پیش‌بینی مرتبه اول و دوم برای بازسازی سیگنال مرجع هنگام قطع ارتباط مقایسه شده‌اند.

برای معادلات کامل، بهره‌های کنترلی و جزئیات نتایج، به گزارش اصلی پروژه مراجعه شود.

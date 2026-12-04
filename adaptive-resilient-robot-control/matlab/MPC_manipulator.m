clc
clear
nlobj = nlmpc(4,4,2);
nlobj.Ts = 0.1;
nlobj.PredictionHorizon = 10;
nlobj.ControlHorizon = 2;
nlobj.Model.IsContinuousTime = true;
nlobj.Model.StateFcn = "manipulatorStateFcn";
nlobj.Weights.OutputVariables = [2 1 0 0];
nlobj.Weights.ManipulatedVariablesRate = [0 0];
nlobj.Optimization.CustomIneqConFcn = "manipulatorIneqConFcn";

% Validate the continuous-time plant model and passivity constraint before
% opening the Simulink model. The initial input is a nominal zero-torque case.
x0 = [-2;-1;1;1];
u0 = zeros(2,1);
validateFcns(nlobj,x0,u0);

mdl = "manipulatorNLMPC";
open_system(mdl)
sim(mdl);
open_system(mdl + "/Manipulator/states")

 

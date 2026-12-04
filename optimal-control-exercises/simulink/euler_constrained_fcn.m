%% State-costate dynamics for constrained Euler/Pontryagin optimal control

function [x1_dot,x2_dot,x3_dot,x4_dot,p1_dot,p2_dot,p3_dot,p4_dot,p5_dot,p6_dot,w1_dot,w2_dot] = fcn(x1,x2,x3,x4,p1,p2,p3,p4,p5,p6,u1,u2)
x1_dot=x2;
x2_dot=-148.187696*x1 -20.3425788*x2 -498.038508*x3 -66.6954339*x4 +1.32961212*u1+0.678189972*u2;
x3_dot=x4;
x4_dot=-7.54172003*x1 +0.460623238*x2 -116.862250*x3 -22.8805203*x4 +0.508642479*u1+0.00440823482*u2;
p1_dot=x1+148.187696*p2 +7.54172003*p4;
p2_dot=x2+20.3425788*p2 -0.460623238*p4 -p1;
p3_dot=x3+498.038508*p2 +116.862250*p4;
p4_dot=x4+66.6954339*p2 +22.8805203*p4 -p3;
w2_dot=u2'*u2;
w1_dot=u1'*u1;
p5_dot=0;
p6_dot=0;

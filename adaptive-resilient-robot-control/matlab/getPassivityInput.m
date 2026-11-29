function u = getPassivityInput(x,tau)
% Passivity-related input transformation for a two-link manipulator.
q1=x(1); q2=x(2); qd=[1;1;0;0]; K=5;
m1=11; m2=7; l1=1; l2=1; lc1=0.5; lc2=0.5; g=9.81;
G=zeros(2,1);
G(1)=m1*lc1*g*cos(q1)+m2*g*(l2*cos(q1+q2)+l1*cos(q1));
G(2)=m2*lc2*g*cos(q1+q2);
err=x(1:2)-qd(1:2);
u=tau-G+K*err;
end

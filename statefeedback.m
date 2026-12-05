%% system parameter
n=4 ,m=1
J1=0.0108;
J2=0.0103;
Ts=0.001;
kfv=-3.51456;
kpr=2*pi/16000;
k=1.3944;


%% the Plant
A=[0 0 1 0; 0 0 0 1;-k/J1 k/J1 0 0 ; k/J2 -k/J2 0 0]
B=[0;0;1/J1;0]
C=[0 1 0 0]
C1=[1 0 0 0;0 1 0 0]
%% extended plant
Ae=[A zeros(n,m);-C zeros(m,m)]
Be=[B;zeros(m,m)]
%% check controllability
Mc = ctrb(Ae,Be)
Rc=rank(Mc)
%% specifications
zeta1=0.7
w1=7
zeta2=0.6
w2=7
%% close loop poles
p1= -zeta1*w1+i*w1*sqrt(1-zeta1^2)
p2=conj(p1)
p3= -zeta2*w2+i*w2*sqrt(1-zeta2^2)
p4=conj(p3)
p5= -100
Pe=[p1 p2 p3 p4 p5]
%% find K
Ke=place(Ae,Be,Pe)
K=Ke(:,1:n)
Ki=-Ke(:,n+1:n+m)
%% design observer
Mo=obsv(A,C1)
Ro=rank(Mo)
Po=5*Pe(1:n)
L=place(A',C1',Po)'
% stepinfo(y,t)
%%
%plot(t,y(:,[1 2 6]))
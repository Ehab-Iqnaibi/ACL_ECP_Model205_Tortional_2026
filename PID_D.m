clc; clear all
J1=0.0108;
Ts=0.001;
kfv=-3.51456;
kpr=2*pi/16000;
k=1.3944;

num= 1
den=[J1 0 0]
G1=tf(num,den)

%% stability
stability1= isstable(G1)
%% conrallability
[A, B, C, D]=tf2ss (num, den);
cont = ctrb(A,B);
r = rank(cont)

%% design the pd controller 
%sisotool(G1)
kp=   0.3312
kd=  0.08431
ki =0.003304
%u(k)=u(k?1)+a0??e(k)+a1??e(k?1)+a2??e(k?2)
a0 = kp+ki*Ts+kd/Ts   

a1 = -(kp+2*kd/Ts)   
a2= kd/Ts
%      0.83288 (s^2 + 4.663s + 7.123)
 %kp=   16 kd=  0.95 ki =17
               
%% info
stepinfo (y,t)
%%
s = tf('s');

G =     0.084307 *(s+0.01)* (s+3.919)/s;

G_simplified = minreal(G);   % ????? (????? ?????/????? ?????? ?? ????)

G_simplified
clear, clc, format compact;

R1 = 4.36;
Lh = 0.46; 
L1sig = 0.013;
L1 = Lh + L1sig; 
Kt = 40; 
sig1 = L1sig / Lh; 
T1 = L1 / R1;  
Ki1x = R1 / (Kt*2*sig1*T1);

T = sig1*T1*9;
L2 = L1;
R2 = 2.16;
T2 = L2 / R2;
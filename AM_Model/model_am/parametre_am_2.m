clear;
clc;
format short
format compact

% KATALOGOVE UDAJE
p = 2;                         % pocet polov
P = 1500;                      % vykon motora
f = 50;                        % frekvencia siete
U = 380;                       % napatie siete
I = 3.26;                      % nominalny prud
ni = 79;                    % ucinnost
cosfi = 0.882;                 % ucinnik
n = 2875;                      % nominalne otacky
M = 4.98;                     % nominalny moment
R1 = 4.36;                     % odpor statora
R2 = 2.16;                     % odpor rotora prepoc. na stator
Xh = 145.37;                    % hlavna reaktancia
Lh = 0.46;                     % hlavna indukcnost
L1sig = 0.013;                 % rozptylova indukcnost statora
J = 0.0017*15;                % moment zotrvacnosti
Kt = 40;                       % zosilnenie menica
w = n/9.55;




% VYPOCITANE HODNOTY
L1 = Lh + L1sig;               % celkova indukcnost statora
L2 = L1;                          % celkova indukcnost rotora
L2sig = L1sig;                 % rozptylova indukcnost rotora
sig = 1 - (Lh ^ 2 / (L1 * L2));   % koeficient rozpytlu
T1 = L1 / R1;                     % casova konstanta statora
T2 = L2 / R2;                     % casova konstanta rotora
Lm = 2 * Lh / 3;                   % magnetizacna indukcnost
sig1 = L1sig / Lh;              % koeficient rozptylu statora
sig2 = L2sig / Lh;              % koeficient rozptylu rotora

B = 0.002;                          %vyskózne trenie
Mst = 0.05 * M;                 %statické trenie

%usmernene napätie 650V
%amplitúdy závisia na modulácii (PWM, SVM, injektáž 3. harmonickej)
%max amplitúda pre PWM je UDC/2
%pod 3hz -> Uboost

Tsmall = 2*sig*T1;
Ki = R1 / (Kt*2*sig*T1);
K = (3*p*Lh) / (2*(1+sig2));
i2mN = 0.57;

% VYPOCET REGULATORA MAGNETIZACNEHO PRUDU
Kri2m = T2 / (4*sig*T1);
Trwi2m = T2;
Tii2m = Trwi2m / Kri2m;
Tt1 = Tii2m;

% VYPOCET REGULATORA RYCHLOSTI
Trw = 8*sig*T1;
Krw = (J*(1+sig2)) / (6*sig*T1*p*p*Lh*i2mN);
Tiw = Trw/Krw;
Tt2 = Tiw;
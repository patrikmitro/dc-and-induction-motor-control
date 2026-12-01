clear;
clc;
format short
format compact

% KATALOGOVE UDAJE

p=2;                         % pocet polov
P=7500;                      % vykon motora
f=50;                        % frekvencia siete
U=380;                       % napatie siete
I=14.7;                      % nominalny prud
ni=0.855;                    % ucinnost
cosfi=0.904;                 % ucinnik
n=2925;                      % nominalne otacky
M=24.48;                     % nominalny moment
R1=0.39;                     % odpor statora
R2=0.31;                     % odpor rotora prepoc. na stator
Xh=53.16;                    % hlavna reaktancia
Lh=0.17;                     % hlavna indukcnost
L1sig=0.003;                 % rozptylova indukcnost statora
J=0.01766*10;                % moment zotrvacnosti
Kt=40;                       % zosilnenie menica
w=n/9.55;


% VYPOCITANE HODNOTY

L1=Lh+L1sig;                 % celkova indukcnost statora
L2=L1;                       % celkova indukcnost rotora
L2sig=L1sig;                 % rozptylova indukcnost rotora
sig=1-(Lh^2/(L1*L2));        % koeficient rozpytlu
T1=L1/R1;                    % casova konstanta statora
T2=L2/R2;                    % casova konstanta rotora
Lm=2*Lh/3;                   % magnetizacna indukcnost
sig1=L1sig/Lh;               % koeficient rozptylu statora
sig2=L2sig/Lh;               % koeficient rozptylu rotora


% REGULATOR PRUDU i1x a i1y
KI=R1/(2*sig*T1*Kt);

% REGULATOR MAGNEZITAZCNEHO PRUDU

TrI=T2;
KrI=T2/(2*2*sig*T1);
TiI=TrI/KrI;

% VYPOCET NOMINALNEHO MAGNETIZACNEHO PRUDU

K=((3*p/2)*(Lh/(1+sig2)));                     % nnahradna konstanta pre vypocet rovnice
D=(-K^2*2*I^2)^2-(4*K^2*M^2);                  % diskriminant rovnice
i1y1=sqrt((-(-K^2*2*I^2)+sqrt(D))/(2*K^2));    
i1y2=sqrt((-(-K^2*2*I^2)-sqrt(D))/(2*K^2));    
i2mN1=i1y1/(sqrt(2));                          % odmocneny prvy koren rovnice
i2mN2=i1y2/(sqrt(2));                         % odmocneny druhy koren rovnice

i2mN=i2mN2;                                    % nominalny magnetizacny prud


% REGULATOR UHLOVEJ RYCHLOSTI

Trw=4*2*sig*T1;                               % casova konstanta PI regulatora uhl. rychlosti
Krw=(J*(1+sig2))/(6*sig*T1*p^2*Lh*i2mN);  % zosilnenie PI regulatora uhl. rychlosti
Tiw=Trw/Krw;


% OBMEDZOVACE NAPATIA NA VYSTUPE MENICA
Ulim=380;


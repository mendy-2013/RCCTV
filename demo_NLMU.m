clear all;clc;	
load('pure_DCmall.mat')
Ohsi = Normalize(Ori_H);
Nhsi      = Ohsi;
[M,N,p]   = size(Ohsi);

noiselevel = 0.4*ones(p,1);
%ratio = 0.15*rand(p,1);
%% Gaussian noise
for i = 1:p
     Nhsi(:,:,i)=Ohsi(:,:,i)  + noiselevel(i)*randn(M,N);
end
rk=5;
tic;
output_image = NLMU(Nhsi,rk,Ohsi);
time = toc;
[mpsnr,mssim,ergas]=msqia(Ohsi, output_image);

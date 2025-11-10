clear all;clc;	
%load('Simu_indian.mat')
load('pure_DCmall.mat')
Ohsi = Normalize(Ori_H);
Nhsi      = Ohsi;
[M,N,p]   = size(Ohsi);

noiselevel = 0.075*ones(p,1);
ratio = 0.1*ones(p,1);
%% Gaussian noise
for i = 1:p
     Nhsi(:,:,i)=Ohsi(:,:,i)  + noiselevel(i)*randn(M,N);
end
for i = 1:p
     Nhsi(:,:,i)=imnoise(Nhsi(:,:,i),'salt & pepper',ratio(i));
end

rk=6;
beta = 1;
lamb = 2;% 5,0.5
tic;
output_image = RCNLM(Nhsi,rk,beta,lamb,Ohsi);
time = toc;
[mpsnr,mssim,ergas]=msqia(Ohsi, output_image)

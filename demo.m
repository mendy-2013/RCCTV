clear all;clc;	
%load('Simu_indian.mat')
load('pure_DCmall.mat')
Ohsi = Normalize(Ori_H);
Nhsi      = Ohsi;
[M,N,p]   = size(Ohsi);

noiselevel = 0.075*randn(p,1);
ratio = 0.15*rand(p,1);
%% Gaussian noise
for i = 1:p
     Nhsi(:,:,i)=Ohsi(:,:,i)  + noiselevel(i)*randn(M,N);
end
for i = 1:p
     Nhsi(:,:,i)=imnoise(Nhsi(:,:,i),'salt & pepper',ratio(i));
end

r=8;
beta = 50;
lambda = 1;% 5,0.5
tau = [0.8,0.8];% need to fine tune
index =1;
tic;
output_image = RCTV(Nhsi, beta,lambda, tau, r);
time(index) = toc;
[mpsnr(index),mssim(index),ergas(index)]=msqia(Ohsi, output_image);

index =2;
tic;
lambda = 6/sqrt(M*N);% need to be fine tuned,c/sqrt(M*N);
output_image = RCCTV_RPCA(Nhsi, r,lambda);
time(index) = toc;
[mpsnr(index),mssim(index),ergas(index)]=msqia(Ohsi, output_image);
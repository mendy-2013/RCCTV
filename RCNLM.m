function [output_image,U,V] = RCNLM(Nhsi,rk,beta,lamb,Ohsi)
[M,N,p] = size(Nhsi);
D =reshape(Nhsi,[M*N,p]);
[u,s,v]=svd(D,'econ');
U = u(:,1:rk)*s(1:rk,1:rk);
V = v(:,1:rk);
E = zeros([M*N,p]);
S = zeros([M*N,p]);
Y = zeros([M*N,p]);
rho = 1.5;
mu  = 0.01;
maxiter = 100;
for ii = 1:maxiter
    %% Update U via NLM
    U_tmp = (D-E-S+Y/mu)*V;
    for k =1:rk
        tmp= imnlmfilt(reshape(U_tmp(:,k),[M,N]));
        U(:,k)=tmp(:);
    end
    %% Update V viaa SVD
    [B,~,C]=svd((D-E-S+Y/mu)'*U,'econ');
    V = B*C';
    X= U*V';
    %% Update E
    E = mu*(D-X-S+Y/mu)/(mu+2*beta);
    %% Update S
    S = softthre(D-X-E+Y/mu,lamb/mu);
    X=U*V';
    %% ADMM
    Y = Y+ mu*(D-X-E-S);
    mu = min(1e8,mu*rho);
    output_image = reshape(X,[M,N,p]);
    [mpsnr,mssim,~]=msqia(Ohsi, output_image);
    fprintf(' iter =%d, mu=%.2f, mpsnr =%2.2f, mssim=%.4f\n',ii,mu, mpsnr,mssim);
end
end
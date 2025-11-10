function [output_image,U,V] = NLMU(Nhsi,rk,Ohsi)
[M,N,p] = size(Nhsi);
D =reshape(Nhsi,[M*N,p]);
Y = D;
lamb = 0.2;
maxiter = 1;
for ii = 1:maxiter
    %% low-rank decompsotion
    [u,s,v]=svd(Y,'econ');
    V=v(:,1:rk);
    U_tmp = u(:,1:rk)*s(1:rk,1:rk);
    U = U_tmp;
    %% NLM denoisier
    for k =1:rk
        %tmp= imgaussfilt(reshape(U_tmp(:,k),[M,N]));
        %tmp= medfilt2(reshape(U_tmp(:,k),[M,N]),[3,3]);
        %tmp= wiener2(reshape(U_tmp(:,k),[M,N]),[3,3]);
        %tmp= imnlmfilt(reshape(U_tmp(:,k),[M,N]));
        U(:,k)=tmp(:);
    end
    X=U*V';
    %% refinement
    Y = (1-lamb)*D+lamb*X;
    output_image = reshape(X,[M,N,p]);
    [mpsnr,mssim,~]=msqia(Ohsi, output_image);
    fprintf(' iter =%d, rk=%d, mpsnr =%2.2f, mssim=%.4f\n',ii,rk, mpsnr,mssim);
end
function [RecoverImg,U,V] = RCCTV_RPCA(Nhsi, rk, lambda)
%% Input Varaible
%   Nhsi   --- Polluted HSI data
%   lambda --- trade-off parameter of sparse noise
%   rk     --- rank of needed-to-be recovered Tensor along mode-3
%% Output Variable
%   RecoverImg  --- Denoised HSI
%   U           --- Representative Coefficient Image(RCI)
%   V           --- Orthogonal Basis
%% Initializing admm variables
tol     = 1e-5;
maxIter = 100;
rho     = 1.5;
max_mu  = 1e6;
[M,N,p] = size(Nhsi);
D       = zeros(M*N,p) ;
for i=1:p
    bandp = Nhsi(:,:,i);
    D(:,i)= bandp(:);
end
if nargin < 2
    rk = 10;
end
if nargin < 3
    lambda = 2/sqrt(M*N);
end

% initialize
Y = D;
norm_two = lansvd(Y, 1, 'L');
norm_inf = norm( Y(:), inf);
dual_norm = max(norm_two, norm_inf);
mu = 1/norm_two;
normD   = norm(D,'fro');
%% FFT setting
h               = M;
w               = N;
d               = rk;
sizeU           = [h,w,d];
%% 
Eny_x   = ( abs(psf2otf([+1; -1], [h,w,d])) ).^2  ;
Eny_y   = ( abs(psf2otf([+1, -1], [h,w,d])) ).^2  ;
determ  =  Eny_x + Eny_y;
%% Initializing optimization variables
[u,s,v]= svd(D,'econ');
U              = u(:,1:rk)*s(1:rk,1:rk);
V              = v(:,1:rk);
E              = zeros(M*N,p);%Sparse

M1 = zeros(M*N,rk); % Dx_U-G1
M2 = zeros(M*N,rk); % Dx_U-G2
M3 = Y/dual_norm;%zeros(M*N,p); % D - UV^T-E
% main loop
iter = 0;
eps =1e-4;
tic
while iter<maxIter
    iter          = iter + 1;  
    %% -Update G1,G2
    [B,C,P]= svd(reshape(diff_x(U,sizeU),[M*N,rk])+M1/mu,'econ');
    G1 = B*softthre(C,1/mu)*P';
    [B,C,P]= svd(reshape(diff_y(U,sizeU),[M*N,rk])+M2/mu,'econ');
    G2 = B*softthre(C,1/mu)*P';
    %% -Update U
    diffT_p  = diff_xT(G1-M1/mu,sizeU)+diff_yT(G2-M2/mu,sizeU);
    temp     = (D-E+M3/mu)*V;
    numer1   = reshape( diffT_p +temp(:), sizeU);
    x        = real( ifftn( fftn(numer1) ./ (determ + 1+eps) ) );
    U        = reshape(x,[M*N,rk]);
    %% -Update V
    [u,~,v]     = svd((D-E+M3/mu)'*U,'econ');
    V           = u*v';
    %% -Update E
    E = softthre(D-U*V'+M3/mu,lambda/mu);
    %% -Update Multiplier
    leq1 = reshape(diff_x(U,sizeU),[M*N,rk])-G1;
    leq2 = reshape(diff_y(U,sizeU),[M*N,rk])-G2;
    leq3 = D-U*V'-E;
    stopC1 = norm(leq1,'fro')/normD;
    stopC2 = norm(leq2,'fro')/normD;
    stopC3 = norm(leq3,'fro')/normD;
    if mod(iter,10)==0
        disp(['iter ' num2str(iter) ',mu=' num2str(mu,'%2.1e')  ...
                ',U_x rele = ' num2str(stopC1,'%2.3e') ',U_y rele = ' num2str(stopC2,'%2.3e')...
                ',X-UV = ' num2str(stopC3,'%2.3e')]);
    end
    if stopC1<tol && stopC2<tol && stopC3 <tol
        break;
    else
        M1 = M1 + mu*leq1;
        M2 = M2 + mu*leq2;
        M3 = M3 + mu*leq3;
        mu = min(max_mu,mu*rho); 
    end 
end
RecoverImg = reshape(U*V',[M,N,p]);
end

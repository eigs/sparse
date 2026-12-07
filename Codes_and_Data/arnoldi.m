  function [U, vals, res] = arnoldi (A,v,m) 
% function [U, vals, res] = arnoldi (A,v,m) 
% performs m steps of the arnoldi process. 
% V is n x (m+1) - contains v1 ... v_{m+1} 
% H is (m+1) x m 
%-----------------------------------------------
ro = norm(v);
if (ro == 0);, error('div by 0');,end
V(:,1) = v/ro; 
for j=1:m 
    w = A*V(:,j)  ;
%%-------------------- modified GS  ;
    for i=1:j
        t = w'*V(:,i)  ;
	w = w - t*V(:,i)  ;
        H(i,j) = t  ;
    end
%%-------------------- get V(:,i+1) 
    t = norm(w,2)  ;
    H(j+1,j) = t  ;
    if (t<=eps*ro), error(' Div by zero');, end
    t = 1.0 / t  ;
    V(:,j+1) = w*t  ;
end  
%%-------------------- get approximate eigenvectors
%%                     and vals
H = H(1:m,:);
[W, D] = eig(H);
U = V(:,1:m)*W;
R = A*U - U*D;
vals = diag(D);
res = sqrt(sum(R .* conj(R), 1));
res = res(:);


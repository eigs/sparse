   function [Q,T,res] = subsit1(A, Q, sig, nit, p) 
%% function [Q,T,res] = subsit1(A, Q, sig, nit, p) 
%% 
%% does "nit" steps of subspace iteration 
%% (with a Schur projection every 10 steps)
%% p = number of desired eigenvalues-must be<=size(Q,2)
%% uses B = A - sig*I to iterate    
%% on return
%% Q = Orth. basis of invariant subspace
%% T = Q'*A*Q = projection of A on Q.
%%------------------------------------------------ 
%% Q = qr(Q,0); AQ = A*Q;
 k = 0;
 fi =1;
 for i=1:nit
   Q = A*Q - sig*Q;
%%-------------------- Rayleigh-Ritz
   if (mod(i,10) == 0)
     [Q,~] = qr(Q,0); 
     AQ = A*Q;
     [U,T] = eig(Q'*AQ);
%%-------------------- select p dominant eigenvalues
     [~, indx] = sort(abs(diag(T)),'descend');
     U = U(:,indx);
     T = T(indx,indx);
     Q = Q*U;
%%-------------------- check 'invariance' measure
     R = A*Q(:,1:p) - Q(:,1:p)*T(1:p,1:p);
     t =  norm(R,1);
     k = k+1;   res(k) = t; 
     fprintf(fi,' it %3d ; res: %10.4e  \n',i,t);
%%-------------------- new Q for next iteration
   end 
 end



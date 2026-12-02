   function [v,res] = powerit2(A, v, nit, tol)
%% function [v,res] = powerit2(A, v, nit, tol)   
%% does nit steps of the power method 
%% starging with (input) v - output v
%% 
 for i=1:nit
   v = A*v;
   [t,k] = max(abs(v));
   alpha = v(k);
   if (alpha == 0) 
     error('ERR. division by 0 -- STOP') 
   end
   v = v / alpha;
   res = norm(A*v - alpha*v) ;
   fprintf(1,...
	   ' iter %3d -> res=%12.4e alph=%12.4e\n',...
	   i,res,alpha);
   if (res < tol), return, end
 end
 

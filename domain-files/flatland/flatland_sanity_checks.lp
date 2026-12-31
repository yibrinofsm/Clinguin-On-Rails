% % ============================================================
% % FILE: flatland_sanity_check.lp
% % ============================================================
% %
% % PURPOSE:
% % This file contains rules that validate Flatland-specific
% % instances 


% % Trains require an existing track at the destination cell.
% type_placement_requirement(train,track).
% % :-position(N,start,A),position(N,start,A).

% % Every object of type train has exactly one start position
% :-object(O,train),#count{N:cell(N),position(N,start,O)}!=1.

% % Every object of type train has exactly one end position
% % 1{position(N,end,O):cell(N)}1:-object(O,train).
% :-object(O,train),#count{N:cell(N),position((N),end,O)}!=1.


% % A train cannot have the same start and end position
% :-cell((N)),object(O,train),position(N,start,O),position(N,end,O).

% % No two trains have the same start position
% :-cell((N)),object(O1,train),object(O2,train),position(N,start,O1),position(N,start,O2),O1!=O2.

% % No two trains have  the same end position
% :-cell((N)),object(O1,train),object(O2,train),position(N,end,O1),position(N,end,O2),O1!=O2.

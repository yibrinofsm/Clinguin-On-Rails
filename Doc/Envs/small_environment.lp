start(0,(0,2),0,w).%%#(\label{lst:network:example:start}#)
end(0,(2,2),12).   %%#(\label{lst:network:example:end}#)
speed(0,1).

cell((0,0),    0).  cell((0,1),16386).  cell((0,2),1025).  cell((0,3),4608).
cell((1,0),16386).  cell((1,1),38433).  cell((1,2),1025).  cell((1,3),6672).
cell((2,0),   72).  cell((2,1), 3089).  cell((2,2),1025).  cell((2,3),2064).

% Train Drive

% i=0:(0,2),w; 
% i=1:(0,1),s;
% i=2:(1,1),s; 
% i=3:(2,1),w; 
% i=4:(2,0),n; 
% i=5:(1,0),e; 
% i=6:(1,1),e; 
% i=7:(1,2),e; 
% i=8:(1,2),e; 
% i=9:(1,3),s; 
% i=10:(2,3),w; 
% i=11:(2,2),w
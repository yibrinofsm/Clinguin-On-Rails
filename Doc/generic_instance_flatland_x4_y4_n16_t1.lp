
% ============================================================
% FILE: flatland_generic_x3_y4.lp
% ============================================================
%  This file defines a Flatland instance using our generic ASP representation
% ##########################################################
% Generic Flatland instance using node/1,object/2, property/3,
% Generic Flatland instance using object/2, property/3,
% and position/3.
% ##########################################################
% directions
% Flatland considers a set D={n,e,s,w} of cardinal directions.

dir(n). 
dir(s). 
dir(w). 
dir(e).

%Inverse(operation on the directions)

inverse(n,s).     
inverse(s,n).    
inverse(w,e).     
inverse(e,w).

% Offset
% offset/3.  % offset(D, DX, DY)
%  to move one step in direction D, add DX to the row and DY to the column.

offset(n,-1,0).   
offset(s,1,0).   
offset(w,0,-1).   
offset(e,0,1).
% ----------------------------------------------------------
% Objects
% What object exist, and what kind of object is it
% object(ObjectName,ObjectType)
% ----------------------------------------------------------



% Train
object(train(0),train).
% object(train(1),train).


% Tracks
object(track(16386),track).
object(track(1025),track).
object(track(4608),track).
object(track(38433),track).
object(track(6672),track).
object(track(72),track).
object(track(3089),track).
object(track(2064),track).


% ----------------------------------------------------------
% Properties
% property(ObjectName, PropertyName, Value)
% What attribute does an object have, and what is its value?
% ----------------------------------------------------------


% Train Properties

% Train0
property(train(0),dep,0).
property(train(0),direction,1).
property(train(0),arr,12).
property(train(0),speed,1).
property(train(0),id,0).

% % Train1
% property(train(1),dep,0).
% property(train(1),direction,0).
% property(train(1),arr,12).
% property(train(1),speed,1).
% property(train(1),id,1).

% Track Properties
property(track(2064),code,2064).
property(track(4608),code,4608).
property(track(38433),code,38433).
property(track(6672),code,6672).
property(track(72),code,72).
property(track(3089),code,3089).
property(track(2064),code,2064).
property(track(16386),code,16386).
property(track(1025),code,1025).

% ----------------------------------------------------------
% Track positions
% position((Row,Column), Role, ObjectName)
% ----------------------------------------------------------

% position((0,0),cell,track(0)).
position((0,1),cell,track(16386)).
position((0,2),cell,track(1025)).
position((0,3),cell,track(4608)).

position((1,0),cell,track(16386)).
position((1,1),cell,track(38433)).
position((1,2),cell,track(1025)).
position((1,3),cell,track(6672)).

position((2,0),cell,track(72)).
position((2,1),cell,track(3089)).
position((2,2),cell,track(1025)).
position((2,3),cell,track(2064)).


% ----------------------------------------------------------
% Train start and end positions
% ----------------------------------------------------------

position((0,2),start,train(0)).
position((2,2),end,train(0)).



% % % ----------------------------------------------------------
% % % x and y dimension
% % % ----------------------------------------------------------
row(0..3).
col(0..3).

% % ---------- NODES----------
node((R,C)) :- row(R), col(C).
% % % ----------------------------------------------------------





% cell((0,0),    0).  cell((0,1),16386).  cell((0,2),1025).  cell((0,3),4608).
% cell((1,0),16386).  cell((1,1),38433).  cell((1,2),1025).  cell((1,3),6672).
% cell((2,0),   72).  cell((2,1), 3089).  cell((2,2),1025).  cell((2,3),2064).

% node((0,0)).
% node((0,1)).
% node((0,2)).
% node((0,3)).
% node((1,0)).
% node((1,1)).
% node((1,2)).
% node((1,3)).
% node((2,0)).
% node((2,1)).
% node((2,2)).
% node((2,3)).


% position((0,0),cell,O),object(O,track),property(track(0),code,0).
% position((0,1),cell,O),object(O,track),property(track(16386),code,16386).
% position((0,2),cell,O),object(O,track),property(track(1025),code,1025).
% position((0,3),cell,O),object(O,track),property(track(4608),code,4608).
% position((1,0),cell,O),object(O,track),property(track(16386),code,16386).
% position((1,1),cell,O),object(O,track),property(track(38433),code,38433).
% position((1,2),cell,O),object(O,track),property(track(1025),code,1025).
% position((1,3),cell,O),object(O,track),property(track(6672),code,6672).
% position((2,0),cell,O),object(O,track),property(track(72),code,72).
% position((2,1),cell,O),object(O,track),property(track(3089),code,3089).
% position((2,2),cell,O),object(O,track),property(track(1025),code,1025).
% position((2,3),cell,O),object(O,track),property(track(2064),code,2064).   

% link/3 
% link(T, A, B)=track type T has a physical piece of rail 
% joining side A of the node to side B of the node."
% Track Type 1 - Straight

% Vertical track
link(X, n, s):-object(X,track),property(X,code,32800).

% Horizontal track
link(X, w, e):-object(X,track),property(X,code,1025).

% Track Type 8 - Curve
link(X,s, w):-object(X,track),property(X,code,4608).
link(X, e, s):-object(X,track),property(X,code,16386).
link(X,n, e):-object(X,track),property(X,code,72).
link(X,w, n):-object(X,track),property(X,code,2064).

% Track Type 2 - Simple switch (left)
link(X, n, s):-object(X,track),property(X,code,37408).
link(X, s, w):-object(X,track),property(X,code,37408).

link(X, w, e):-object(X,track),property(X,code,17411).
link(X, e, s):-object(X,track),property(X,code,17411).

link(X, n, s):-object(X,track),property(X,code,32872).
link(X, n, e):-object(X,track),property(X,code,32872).

link(X,  w, e):-object(X,track),property(X,code,3089).
link(X,  w, n):-object(X,track),property(X,code,3089).

% Track Type 9 - Simple switch (right)
link(X, n, s):-object(X,track),property(X,code,49186).
link(X, e, s):-object(X,track),property(X,code,49186).

link(X, w, e):-object(X,track),property(X,code,1097).
link(X,  n, e):-object(X,track),property(X,code,1097).

link(X, n, s):-object(X,track),property(X,code,34864).
link(X, w, n):-object(X,track),property(X,code,34864).

link(X,  w, e):-object(X,track),property(X,code,5633).
link(X,  s, w):-object(X,track),property(X,code,5633).

% Track Type 3 - Diamond crossing
link(X, n, s):-object(X,track),property(X,code,33825).
link(X, w, e):-object(X,track),property(X,code,33825).

% Track Type 4 - Single-slip switch

link(X, n, s):-object(X,track),property(X,code,38433).
link(X, w, e):-object(X,track),property(X,code,38433).
link(X, s, w):-object(X,track),property(X,code,38433).

link(X, n, s):-object(X,track),property(X,code,50211).
link(X, w, e):-object(X,track),property(X,code,50211).
link(X, e, s):-object(X,track),property(X,code,50211).

link(X, n, s):-object(X,track),property(X,code,33897).
link(X, w, e):-object(X,track),property(X,code,33897).
link(X, n, e):-object(X,track),property(X,code,33897).

link(X, n, s):-object(X,track),property(X,code,35889).
link(X, w, e):-object(X,track),property(X,code,35889).
link(X, w, n):-object(X,track),property(X,code,35889).

% Track Type 5 - Double-slip switch

link(X, n, s):-object(X,track),property(X,code,38505).
link(X, w, e):-object(X,track),property(X,code,38505).
link(X, n, e):-object(X,track),property(X,code,38505).
link(X, s, w):-object(X,track),property(X,code,38505).

link(X, n, s):-object(X,track),property(X,code,52275).
link(X, w, e):-object(X,track),property(X,code,52275).
link(X, e, s):-object(X,track),property(X,code,52275).
link(X, w, n):-object(X,track),property(X,code,52275).

% Track Type 6 - Symmetrical switch

link(X, e, s):-object(X,track),property(X,code,20994).
link(X, s, w):-object(X,track),property(X,code,20994).

link(X, n, e):-object(X,track),property(X,code,16458).
link(X, e, s):-object(X,track),property(X,code,16458).

link(X,  w, n):-object(X,track),property(X,code,2136).
link(X,  n, e):-object(X,track),property(X,code,2136).

link(X,s,w):-object(X,track),property(X,code,6672).
link(X,w,n):-object(X,track),property(X,code,6672).
% If there is some object O that is a track, and that object's code property is T, and track type T has a link connecting side A to side B, 
% and DI is the opposite direction of A — then T has a transition: a train traveling in direction DI (and so entering through side A) 
% can exit the cell heading toward B.
transition(T,(DI,B)) :- link(T,A,B),inverse(A,DI).
transition(T,(DI,A)) :- link(T,A,B),inverse(B,DI).






% connected((0,1),s,(1,1)) connected((0,1),e,(0,2)) 
% connected((0,2),e,(0,3)) connected((0,2),w,(0,1)) 
% connected((0,3),w,(0,2)) connected((0,3),s,(1,3)) 
% connected((1,0),s,(2,0)) connected((1,0),e,(1,1)) 
% connected((1,1),s,(2,1)) connected((1,1),w,(1,0)) 
% connected((1,1),e,(1,2)) connected((1,1),n,(0,1)) 
% connected((1,2),e,(1,3)) connected((1,2),w,(1,1)) 
% connected((1,3),w,(1,2)) connected((1,3),n,(0,3)) 
% connected((1,3),s,(2,3)) connected((2,0),e,(2,1)) 
% connected((2,0),n,(1,0)) connected((2,1),e,(2,2)) 
% connected((2,1),n,(1,1)) connected((2,1),w,(2,0)) 
% connected((2,2),e,(2,3)) connected((2,2),w,(2,1)) 
% connected((2,3),n,(1,3)) connected((2,3),w,(2,2))

% node((0,0)) 
% node((1,0)) 
% node((2,0)) 
% node((3,0)) 
% node((0,1)) 
% node((1,1)) 
% node((2,1)) 
% node((3,1)) 
% node((0,2)) 
% node((1,2)) 
% node((2,2)) 
% node((3,2)) 
% node((0,3)) 
% node((1,3)) 
% node((2,3)) 
% node((3,3)) 
% edge((0,1),(1,1)) 
% edge((1,0),(2,0)) 
% edge((0,1),(0,2)) 
% edge((1,0),(1,1)) 
% edge((0,2),(0,3)) 
% edge((1,2),(1,3)) 
% edge((2,2),(2,3)) 
% edge((0,2),(0,1)) 
% edge((1,2),(1,1)) 
% edge((2,2),(2,1)) 
% edge((0,3),(0,2)) 
% edge((0,3),(1,3)) 
% edge((1,1),(2,1)) 
% edge((1,1),(1,0)) 
% edge((1,1),(1,2)) 
% edge((1,1),(0,1)) 
% edge((1,3),(1,2)) 
% edge((1,3),(0,3)) 
% edge((1,3),(2,3)) 
% edge((2,0),(2,1)) 
% edge((2,0),(1,0)) 
% edge((2,1),(2,2)) 
% edge((2,1),(1,1)) 
% edge((2,1),(2,0))
%  edge((2,3),(1,3)) 
%  edge((2,3),(2,2)) 

%  adjacent((0,0),s,(1,0)) 
%  adjacent((1,0),s,(2,0)) adjacent((2,0),s,(3,0)) adjacent((0,1),s,(1,1)) 
%  adjacent((1,1),s,(2,1)) adjacent((2,1),s,(3,1)) adjacent((0,2),s,(1,2)) 
%  adjacent((1,2),s,(2,2)) adjacent((2,2),s,(3,2)) adjacent((0,3),s,(1,3)) 
%  adjacent((1,3),s,(2,3)) adjacent((2,3),s,(3,3)) adjacent((0,0),e,(0,1)) 
%  adjacent((1,0),e,(1,1)) adjacent((2,0),e,(2,1)) adjacent((3,0),e,(3,1)) 
%  adjacent((0,1),e,(0,2)) adjacent((1,1),e,(1,2)) adjacent((2,1),e,(2,2)) 
%  adjacent((3,1),e,(3,2)) adjacent((0,2),e,(0,3)) adjacent((1,2),e,(1,3)) 
%  adjacent((2,2),e,(2,3)) adjacent((3,2),e,(3,3)) adjacent((1,0),n,(0,0)) 
%  adjacent((2,0),n,(1,0)) adjacent((3,0),n,(2,0)) adjacent((1,1),n,(0,1)) 
%  adjacent((2,1),n,(1,1)) adjacent((3,1),n,(2,1)) adjacent((1,2),n,(0,2)) 
%  adjacent((2,2),n,(1,2)) adjacent((3,2),n,(2,2)) adjacent((1,3),n,(0,3)) 
%  adjacent((2,3),n,(1,3)) adjacent((3,3),n,(2,3)) adjacent((0,1),w,(0,0)) 
%  adjacent((1,1),w,(1,0)) adjacent((2,1),w,(2,0)) adjacent((3,1),w,(3,0)) 
%  adjacent((0,2),w,(0,1)) adjacent((1,2),w,(1,1)) adjacent((2,2),w,(2,1)) 
%  adjacent((3,2),w,(3,1)) adjacent((0,3),w,(0,2)) adjacent((1,3),w,(1,2)) 
%  adjacent((2,3),w,(2,2)) adjacent((3,3),w,(3,2)) connected((0,1),s,(1,1)) 

%  connected((1,0),s,(2,0)) connected((0,1),e,(0,2)) connected((1,0),e,(1,1)) 
%  connected((0,2),e,(0,3)) connected((1,2),e,(1,3)) connected((2,2),e,(2,3)) 
%  connected((0,2),w,(0,1)) connected((1,2),w,(1,1)) connected((2,2),w,(2,1)) 
%  connected((0,3),w,(0,2)) connected((0,3),s,(1,3)) connected((1,1),s,(2,1)) 
%  connected((1,1),w,(1,0)) connected((1,1),e,(1,2)) connected((1,1),n,(0,1)) 
%  connected((1,3),w,(1,2)) connected((1,3),n,(0,3)) connected((1,3),s,(2,3)) 
%  connected((2,0),e,(2,1)) connected((2,0),n,(1,0)) connected((2,1),e,(2,2)) 
%  connected((2,1),n,(1,1)) connected((2,1),w,(2,0)) connected((2,3),n,(1,3)) 
%  connected((2,3),w,(2,2))
% SATISFIABLE

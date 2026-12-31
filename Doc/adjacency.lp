
% % Two nodes are adjacent in direction D if both nodes exist, a movement offset for direction D exists, and the second node's coordinates can be 
% % obtained by applying that offset to the first node.

% Adjacency
adjacent((X,Y),D,(X2,Y2)) :- node((X,Y)), node((X2,Y2)), offset(D,DX,DY), X2 = X+DX, Y2 = Y+DY,dir(D).
% :-node((X,Y)),node((X,Y)),


% Connectedness
% Two railway track cells are connected in direction D if they are adjacent, both cells contain railway track objects, 
% and the railway transitions of both tracks allow movement in that direction.
connected((X,Y),D,(X',Y')):-adjacent((X,Y),D,(X',Y')),position((X,Y),cell,O1),object(O1,track),position((X',Y'),cell,O2),object(O2,track),transition(O1,(_,D)),transition(O2,(D,_)).

% edge((X,Y),(X',Y')):-connected((X,Y),D,(X',Y')).

% vertex((X,Y);(X',Y')):-edge((X,Y),(X',Y')).

% % % direction/3
% % % what direction does this edge represent?
% % direction(C,C',D) :- connected(C,D,C').
% % % the necessary arriving directions when leaving a node" — 
% % % Which direction a train must have previously been heading (i.e., arrived from) in order to legally continue out along this edge.

% % previous(C,C',D'') :-connected(C,D,C'),position(C, cell, O), object(O, track),transition(O,(D'',D)).
% vertex(N,D):-node(N),position(N,cell,O),object(O,track),transition(O,(_,D)).

% % The edge set connects transit pairs where their cells are 
% % connected and the transitions of the tracks allow movement from one direction to another.
% edge((N,D),(N2,D2)):-vertex(N,D),vertex(N2,D2),connected(N,D,N2),position(N2,cell,Tr),object(Tr,track),transition(Tr,(D,D2)).




hyperedge((X,Y),(X',Y'),(X'',Y'')):-connected((X,Y),D,(X',Y')),connected((X',Y'),D2,(X'',Y'')),object(O,track), position((X',Y'),cell,O),transition(O,(D,D2)).
edge(C,C')  :- hyperedge(C,C',_).
edge(C',C'') :- hyperedge(_,C',C'').
% #show adjacent/3.
% #show connected/3.
#show  edge/2.
% #show vertex/2.
% #show direction/3.
% #show previous/3.
#show hyperedge/3.

% Solving...
% Answer: 1 (Time: 0.005s)
% edge(((0,2),w),((0,1),s)) edge(((1,1),n),((0,1),e)) 
% edge(((1,1),w),((1,0),s)) edge(((2,0),n),((1,0),e)) 
% edge(((0,1),e),((0,2),e)) edge(((0,3),w),((0,2),w)) 
% edge(((1,1),e),((1,2),e)) edge(((1,3),w),((1,2),w)) 
% edge(((2,1),e),((2,2),e)) edge(((2,3),w),((2,2),w)) 
% edge(((1,3),n),((0,3),w)) edge(((0,2),e),((0,3),s)) 
% edge(((0,1),s),((1,1),s)) edge(((2,1),n),((1,1),w)) 
% edge(((1,0),e),((1,1),e)) edge(((2,1),n),((1,1),n)) 
% edge(((1,0),e),((1,1),s)) edge(((1,2),w),((1,1),w)) 
% edge(((2,3),n),((1,3),w)) edge(((1,2),e),((1,3),n)) 
% edge(((0,3),s),((1,3),w)) edge(((1,2),e),((1,3),s)) 
% edge(((1,0),s),((2,0),e)) edge(((2,1),w),((2,0),n)) 
% edge(((2,0),e),((2,1),e)) edge(((2,0),e),((2,1),n)) 
% edge(((1,1),s),((2,1),w)) edge(((2,2),w),((2,1),w)) 
% edge(((2,2),e),((2,3),n)) edge(((1,3),s),((2,3),w)) 

% vertex((0,1),s) vertex((1,0),s) vertex((0,1),e) 
% vertex((1,0),e) vertex((0,2),e) vertex((1,2),e) 
% vertex((2,2),e) vertex((0,2),w) vertex((1,2),w) 
% vertex((2,2),w) vertex((0,3),w) vertex((0,3),s) 
% vertex((1,1),s) vertex((1,1),w) vertex((1,1),e) 
% vertex((1,1),n) vertex((1,3),w) vertex((1,3),n) 

% vertex((1,3),s) vertex((2,0),e) vertex((2,0),n) 
% vertex((2,1),e) vertex((2,1),n) vertex((2,1),w) 
% vertex((2,3),n) vertex((2,3),w)
% SATISFIABLE
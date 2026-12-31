% % ============================================================
% % FILE: mapf_sanity_check.lp
% % ============================================================
% %
% % PURPOSE:
% % This file contains rules that validate MAPF-specific
% % instances 

% % Every object of type  agent has exactly one start position.
% % 1{position(N,start,O):node((N))}1:-object(O,agent).
% % :-object(O,agent),#count{N:position(N,start,O)}!=1.

% % Every object of type  agent has exactly one end position.
% % 1{position(N,end,O):node((N))}1:-object(O,agent).
% % :-object(O,agent),#count{N:position(N,end,O)}!=1.

% % An agent cannot have the same start and end position
% % :-node((N)),object(O,agent),position(N,start,O),position(N,end,O).

% % No two agents have the same start position
% % :-node((N)),object(O1,agent),object(O2,agent),position(N,start,O1),position(N,start,O2),O1!=O2.

% % No two agents have  the same end position
% % :-node((N)),object(O1,agent),object(O2,agent),position(N,end,O1),position(N,end,O2),O1!=O2.

% % The Manhattan distance between the agent's starting and ending positions must be greater than or equal to the minimum required distance d
% % dist(D):-D=|X-X2|+|Y-Y2|,object(O,agent),position((X,Y),start,O),position((X2,Y2),end,O).
% % :-dist(D),D<d.
% % Flatland considers a set D={n,e,s,w} of cardinal directions.
% dir(n).
% dir(e).
% dir(s).
% dir(w).
% % Offset
% offset(n,-1,0).
% offset(e,0,1).
% offset(s,1,0).
% offset(w,-1,0).

% % Standard MAPF
% % In classic MAPF formulation, a grid cell has only one property that matters: whether it is free or blocked. 
% % A first cell at the coordinate (X,Y) is adjacent to a second cell at the coordinate (X2,Y2) in direction D if the second cell is obtained by applying  offset to the first cell.
% adjacent((X,Y),D,(X2,Y2)):-node((X,Y)),node((X2,Y2)),offset(D,DX,DY),X2=X+DX,Y2=Y+DY,dir(D).

% % adjacent((X,Y), D, (X2,Y2)) :-
% %     node((X,Y)),
% %     dir(D),
% %     offset(D, DX, DY),
% %     X2 = X + DX,
% %     Y2 = Y + DY,
% %     node((X2,Y2)).
% % There is a wall object at coordinate (R,C) if there is an object of type wall placed at that coordinate.
% wall_at((R,C)) :- position((R,C),cell,O), object(O,wall).
% % edge(C,C') :- adjacent(C,_,C'), not wall(C), not wall(C').
% % "N1 and N2 are edge-connected if they're adjacent, and neither of them has a wall object placed on it."
% % edge(N1,N2):-adjacent(N1,_,N2),not position(N1,cell,O),object(O,wall), not position(N2,cell,O2),object(O2,wall).
% edge(N1,N2) :-adjacent(N1,_,N2), not wall_at(N1),not wall_at(N2).

% A first cell at the coordinate (X,Y) is adjacent to a second cell at the coordinate (X2,Y2) in direction D if the second cell is obtained by applying  offset to the first cell.
adjacent((X,Y),D,(X2,Y2)):-cell((X,Y)),cell((X2,Y2)),offset(D,DX,DY),X2=X+DX,Y2=Y+DY,dir(D).
% There is a wall object at coordinate (R,C) if there is an object of type wall placed at that coordinate.
wall_at((R,C)) :- position((R,C),cell,O), object(O,wall).

% Every coordinate position in the grid that does not contain a 
% wall (obstacle) is considered a node (vertex) in the underlying graph
node((R,C)):-cell((R,C)),not wall_at((R,C)).

% Two nodes N_1 and N_2 are connected by an edge if they are adjacent.
edge(N1,N2):-adjacent(N1,_,N2),node(N1),node(N2).

% ============================================================
% 3-NODE HYPEREDGE FOR A GIVEN NODE
% ============================================================
% A 3-node hyperedge hyperedge(N1,N,N2) captures a path segment
% through node N: one edge entering N from N1, and one edge
% leaving N toward N2. N1 and N2 must be distinct to avoid
% trivial back-and-forth hyperedges.

hyperedge(N1,N,N2) :-
    edge(N1,N),
    edge(N,N2),
    N1 != N2,
    node(N1), node(N), node(N2).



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

#show hyperedge/3.
#show edge/2.
#show node/1.

node((0,0)) node((1,0)) node((2,0)) node((3,0)) 
node((0,1)) node((1,1)) node((2,1)) node((3,1)) node((0,2)) node((1,2)) 
node((3,2)) node((0,3)) node((1,3)) node((2,3)) node((3,3)) 
edge((0,0),(1,0)) edge((1,0),(2,0)) edge((2,0),(3,0))  
edge((0,1),(1,1)) edge((1,1),(2,1)) edge((2,1),(3,1)) 
edge((0,2),(1,2)) edge((0,3),(1,3)) edge((1,3),(2,3)) 
edge((2,3),(3,3)) edge((0,0),(0,1)) edge((1,0),(1,1)) 
edge((2,0),(2,1)) edge((3,0),(3,1)) edge((0,1),(0,2)) 
edge((1,1),(1,2)) edge((3,1),(3,2)) edge((0,2),(0,3)) 
edge((1,2),(1,3)) edge((3,2),(3,3)) edge((1,0),(0,0)) 
edge((2,0),(1,0)) edge((3,0),(2,0)) edge((1,1),(0,1)) 
edge((2,1),(1,1)) edge((3,1),(2,1)) edge((1,2),(0,2)) 
edge((1,3),(0,3)) edge((2,3),(1,3)) edge((3,3),(2,3)) 
edge((0,1),(0,0)) edge((1,1),(1,0)) edge((2,1),(2,0)) 
edge((3,1),(3,0)) edge((0,2),(0,1)) edge((1,2),(1,1)) 
edge((3,2),(3,1)) edge((0,3),(0,2)) edge((1,3),(1,2)) 
edge((3,3),(3,2)) hyperedge((0,0),(1,0),(2,0)) 
hyperedge((0,0),(1,0),(1,1)) hyperedge((1,0),(2,0),(3,0))
 hyperedge((1,0),(2,0),(2,1)) hyperedge((2,0),(3,0),(3,1)) 
 hyperedge((0,1),(1,1),(2,1)) hyperedge((0,1),(1,1),(1,2)) 
 hyperedge((0,1),(1,1),(1,0)) hyperedge((1,1),(2,1),(3,1)) 
 hyperedge((1,1),(2,1),(2,0)) hyperedge((2,1),(3,1),(3,2)) 
 hyperedge((2,1),(3,1),(3,0)) hyperedge((0,2),(1,2),(1,3)) 
 hyperedge((0,2),(1,2),(1,1)) hyperedge((0,3),(1,3),(2,3)) 
 hyperedge((0,3),(1,3),(1,2)) hyperedge((1,3),(2,3),(3,3)) 
 hyperedge((2,3),(3,3),(3,2)) hyperedge((0,0),(0,1),(1,1)) 
 hyperedge((0,0),(0,1),(0,2)) hyperedge((1,0),(1,1),(2,1)) 
 
 hyperedge((1,0),(1,1),(1,2)) hyperedge((1,0),(1,1),(0,1))
  hyperedge((2,0),(2,1),(3,1)) hyperedge((2,0),(2,1),(1,1)) 
  hyperedge((3,0),(3,1),(3,2)) hyperedge((3,0),(3,1),(2,1)) 
  hyperedge((0,1),(0,2),(1,2)) hyperedge((0,1),(0,2),(0,3)) 
  hyperedge((1,1),(1,2),(1,3)) hyperedge((1,1),(1,2),(0,2)) 
  hyperedge((3,1),(3,2),(3,3)) hyperedge((0,2),(0,3),(1,3)) 
  hyperedge((1,2),(1,3),(2,3)) hyperedge((1,2),(1,3),(0,3)) 
  hyperedge((3,2),(3,3),(2,3)) hyperedge((1,0),(0,0),(0,1)) 
  hyperedge((2,0),(1,0),(1,1)) hyperedge((2,0),(1,0),(0,0)) 
  hyperedge((3,0),(2,0),(2,1)) hyperedge((3,0),(2,0),(1,0)) 
  hyperedge((1,1),(0,1),(0,2)) hyperedge((1,1),(0,1),(0,0)) 
  hyperedge((2,1),(1,1),(1,2)) hyperedge((2,1),(1,1),(0,1)) 
  hyperedge((2,1),(1,1),(1,0)) hyperedge((3,1),(2,1),(1,1)) 
  hyperedge((3,1),(2,1),(2,0)) hyperedge((1,2),(0,2),(0,3)) 
  hyperedge((1,2),(0,2),(0,1)) hyperedge((1,3),(0,3),(0,2)) 
  hyperedge((2,3),(1,3),(0,3)) hyperedge((2,3),(1,3),(1,2)) 
  hyperedge((3,3),(2,3),(1,3)) hyperedge((0,1),(0,0),(1,0)) 
  hyperedge((1,1),(1,0),(2,0)) hyperedge((1,1),(1,0),(0,0)) 
  hyperedge((2,1),(2,0),(3,0)) hyperedge((2,1),(2,0),(1,0)) 
  hyperedge((3,1),(3,0),(2,0)) hyperedge((0,2),(0,1),(1,1)) 
  hyperedge((0,2),(0,1),(0,0)) hyperedge((1,2),(1,1),(2,1)) 
  hyperedge((1,2),(1,1),(0,1)) hyperedge((1,2),(1,1),(1,0)) 
  hyperedge((3,2),(3,1),(2,1)) hyperedge((3,2),(3,1),(3,0)) 
  hyperedge((0,3),(0,2),(1,2)) hyperedge((0,3),(0,2),(0,1)) 
  hyperedge((1,3),(1,2),(0,2)) 
hyperedge((1,3),(1,2),(1,1)) hyperedge((3,3),(3,2),(3,1))
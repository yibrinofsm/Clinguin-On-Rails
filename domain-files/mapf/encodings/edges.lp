% A first cell at the coordinate (X,Y) is adjacent to a second cell at the coordinate (X2,Y2) in direction D if the second cell is obtained by applying  offset to the first cell.
adjacent((X,Y),D,(X2,Y2)):-cell((X,Y)),cell((X2,Y2)),offset(D,DX,DY),X2=X+DX,Y2=Y+DY,dir(D).
% There is a wall object at coordinate (R,C) if there is an object of type wall placed at that coordinate.
wall_at((R,C)) :- position((R,C),cell,O), object(O,wall).

% Every coordinate position in the grid that does not contain a 
% wall (obstacle) is considered a node (vertex) in the underlying graph
node((R,C)):-cell((R,C)),not wall_at((R,C)).

% Two nodes N_1 and N_2 are connected by an edge if they are adjacent.
edge(N1,N2):-adjacent(N1,_,N2),node(N1),node(N2).

#show edge/2.
#show node/1.

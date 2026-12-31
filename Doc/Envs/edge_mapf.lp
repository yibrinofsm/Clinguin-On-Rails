% Directions
dir(n).
dir(e).
dir(s).
dir(w).
% Offset
offset(n,-1,0).
offset(e,0,1).
offset(s,1,0).
offset(w,-1,0).

% Standard MAPF
% In classic MAPF formulation, a grid cell has only one property that matters: whether it is free or blocked. In this case, we can use the following sanity checks to ensure that the instance is valid.
adjacent((X,Y),D,(X2,Y2)):-node((X,Y)),node((X2,Y2)),offset(D,DX,DY),X2=X+DX,Y2=Y+DY,dir(D).

% adjacent((X,Y), D, (X2,Y2)) :-
%     node((X,Y)),
%     dir(D),
%     offset(D, DX, DY),
%     X2 = X + DX,
%     Y2 = Y + DY,
%     node((X2,Y2)).

wall_at((R,C)) :- position((R,C),cell,O), object(O,wall).
% edge(C,C') :- adjacent(C,_,C'), not wall(C), not wall(C').
% "N1 and N2 are edge-connected if they're adjacent, and neither of them has a wall object placed on it."
% edge(N1,N2):-adjacent(N1,_,N2),not position(N1,cell,O),object(O,wall), not position(N2,cell,O2),object(O2,wall).
edge(N1,N2) :-adjacent(N1,_,N2), not wall_at(N1),not wall_at(N2).


%  Graph with sub   nodes
% Vertex set is the set of all transit pairs in the grid, 
% where each transit pair consists of a cell and a direction. 
vertex(N,D):-node(N),position(N,cell,O),object(O,track),transition(O,(_,D)).

% The edge set connects transit pairs where their cells are 
% connected and the transitions of the tracks allow movement from one direction to another.
edge((N,D),(N2,D2)):-vertex(N,D),vertex(N2,D2),connected(N,D,N2),position(N2,cell,Tr),object(Tr,track),transition(Tr,(D,D2)).


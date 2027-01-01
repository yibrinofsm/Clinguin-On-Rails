% ============================================================
% FLATLAND GENERIC INSTANCE
% ============================================================
% Grid dimensions : 3 x 4
% Number of cells : 12
% Number of trains: 1
% ============================================================

% ------------------------------------------------------------
% GRID NODES: All nodes in the graph.
% ------------------------------------------------------------
node((0,1)).
node((0,2)).
node((0,3)).
node((1,0)).
node((1,1)).
node((1,2)).
node((1,3)).
node((2,0)).
node((2,1)).
node((2,2)).
node((2,3)).

% ------------------------------------------------------------
% DIRECTED EDGES: Connections between pairs of nodes.
% ------------------------------------------------------------
edge((0,1),(0,2)).
edge((0,1),(1,1)).
edge((0,2),(0,1)).
edge((0,2),(0,3)).
edge((0,3),(0,2)).
edge((0,3),(1,3)).
edge((1,0),(1,1)).
edge((1,0),(2,0)).
edge((1,1),(0,1)).
edge((1,1),(1,0)).
edge((1,1),(1,2)).
edge((1,1),(2,1)).
edge((1,2),(1,1)).
edge((1,2),(1,3)).
edge((1,3),(0,3)).
edge((1,3),(1,2)).
edge((1,3),(2,3)).
edge((2,0),(1,0)).
edge((2,0),(2,1)).
edge((2,1),(1,1)).
edge((2,1),(2,0)).
edge((2,1),(2,2)).
edge((2,2),(2,1)).
edge((2,2),(2,3)).
edge((2,3),(1,3)).
edge((2,3),(2,2)).

% ------------------------------------------------------------
% HYPEREDGES: Connections involving three nodes.
% ------------------------------------------------------------
hyperedge((0,1),(0,2),(0,3)).
hyperedge((0,1),(1,1),(2,1)).
hyperedge((0,2),(0,1),(1,1)).
hyperedge((0,2),(0,3),(1,3)).
hyperedge((0,3),(0,2),(0,1)).
hyperedge((0,3),(1,3),(1,2)).
hyperedge((1,0),(1,1),(1,2)).
hyperedge((1,0),(1,1),(2,1)).
hyperedge((1,0),(2,0),(2,1)).
hyperedge((1,1),(0,1),(0,2)).
hyperedge((1,1),(1,0),(2,0)).
hyperedge((1,1),(1,2),(1,3)).
hyperedge((1,1),(2,1),(2,0)).
hyperedge((1,2),(1,1),(1,0)).
hyperedge((1,2),(1,3),(0,3)).
hyperedge((1,2),(1,3),(2,3)).
hyperedge((1,3),(0,3),(0,2)).
hyperedge((1,3),(1,2),(1,1)).
hyperedge((1,3),(2,3),(2,2)).
hyperedge((2,0),(1,0),(1,1)).
hyperedge((2,0),(2,1),(1,1)).
hyperedge((2,0),(2,1),(2,2)).
hyperedge((2,1),(1,1),(0,1)).
hyperedge((2,1),(1,1),(1,0)).
hyperedge((2,1),(2,0),(1,0)).
hyperedge((2,1),(2,2),(2,3)).
hyperedge((2,2),(2,1),(2,0)).
hyperedge((2,2),(2,3),(1,3)).
hyperedge((2,3),(1,3),(1,2)).
hyperedge((2,3),(2,2),(2,1)).

% ------------------------------------------------------------
% OBJECTS: Objects and their corresponding types.
% ------------------------------------------------------------
object(track(0),track).
object(track(1025),track).
object(track(16386),track).
object(track(2064),track).
object(track(3089),track).
object(track(38433),track).
object(track(4608),track).
object(track(6672),track).
object(track(72),track).
object(train(0),train).

% ------------------------------------------------------------
% POSITIONS: Positions and roles of objects.
% ------------------------------------------------------------
position((0,0),cell,track(0)).
position((0,1),cell,track(16386)).
position((0,2),cell,track(1025)).
position((0,2),start,train(0)).
position((0,3),cell,track(4608)).
position((1,0),cell,track(16386)).
position((1,1),cell,track(38433)).
position((1,2),cell,track(1025)).
position((1,3),cell,track(6672)).
position((2,0),cell,track(72)).
position((2,1),cell,track(3089)).
position((2,2),cell,track(1025)).
position((2,2),end,train(0)).
position((2,3),cell,track(2064)).

% ------------------------------------------------------------
% PROPERTIES: Attributes associated with objects.
% ------------------------------------------------------------
property(track(0),code,0).
property(track(1025),code,1025).
property(track(16386),code,16386).
property(track(2064),code,2064).
property(track(3089),code,3089).
property(track(38433),code,38433).
property(track(4608),code,4608).
property(track(6672),code,6672).
property(track(72),code,72).
property(train(0),arrival,12).
property(train(0),departure,0).
property(train(0),direction,3).
property(train(0),speed,1).

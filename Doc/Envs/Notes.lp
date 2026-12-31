% What is A node ?
A node is an individual location or point in a graph.

% MAPF(Classical)
In a standard grid-based MAPF problem each traverable coordinate position is node unless there is 
no obstacle placed on it. In this case, the node is considered to be blocked and cannot be traversed by any agent.

For a classical MAPF graph formulation:
\[
G=(V,E)
\]
Where:

\[
V=\{v \mid v \text{ is a grid position that does not contain a wall}\}
\]
Or, in words:

\(V\) is the set of all grid positions that are not occupied by walls (obstacles).


% node(((R,C))):-cell((R,C),V),not wall((R,C)).
% node(((R,C))):-cell((R,C)),not position(C,cell,O),object(O,wall).

% A wall exists at coordinate (R,C) if an object of type wall is positioned at that coordinate as a cell.
wall_at((R,C)):-object(O,wall),position((R,C),cell,O).

% A coordinate (R,C) is considered a node if it represents a valid grid cell and there is no wall occupying that cell.
node((R,C)) :-cell((R,C)),not wall_at((R,C)).



I have been interpreting a node as a valid location where an object can be placed. 
In a grid-based MAPF problem with a 4 × 4 grid, I consider every coordinate pair to be 
a node. Therefore, we have 16 nodes in total.

From these nodes, we can generate the edges. Every pair of adjacent nodes creates an edge,
 either as a single directed edge for each neighboring pair or as two oppositely directed 
 edges in a bidirectional directed graph.

However, in Flatland, every coordinate position is referred to as a cell. 
Flatland proposes three distinct graph-based representations. In two of these 
representations, the edges are generated first, and the nodes participating in 
those edges are then identified.

Therefore, the way nodes and edges are constructed appears to be reversed
 in the two domains: in my MAPF representation, we first define the nodes and then 
 generate the edges between them, whereas in two of Flatland's graph-based representations, 
 we first generate the edges and then identify the nodes involved in those edges.
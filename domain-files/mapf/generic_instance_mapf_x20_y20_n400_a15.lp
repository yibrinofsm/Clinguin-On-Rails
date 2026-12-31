% ============================================================
% FILE: mapf_generic_instance_x20_y20_a15.lp
% Grid: 20 x 20, Agents: 15, Wall object: wall(1) at 60 positions
% All coordinates are (row, col)
% ============================================================

% ---------- AGENTS ----------
object(agent(1),agent).  
object(agent(2),agent).  
object(agent(3),agent).
object(agent(4),agent).  
object(agent(5),agent).  
object(agent(6),agent).
object(agent(7),agent).  
object(agent(8),agent).  
object(agent(9),agent).
object(agent(10),agent). 
object(agent(11),agent). 
object(agent(12),agent).
object(agent(13),agent). 
object(agent(14),agent). 
object(agent(15),agent).

 % ---------- WALL OBJECT ----------
object(wall(1),wall).

% Agents ID
property(agent(1),id,1).   
property(agent(2),id,2).  
property(agent(3),id,3).
property(agent(4),id,4).   
property(agent(5),id,5).   
property(agent(6),id,6).
property(agent(7),id,7).   
property(agent(8),id,8).   
property(agent(9),id,9).
property(agent(10),id,10). 
property(agent(11),id,11). 
property(agent(12),id,12).
property(agent(13),id,13). 
property(agent(14),id,14). 
property(agent(15),id,15).


% ---------- STARTS ----------
position((1,2),start,agent(1)).
position((2,18),start,agent(2)).
position((3,1),start,agent(3)).
position((4,10),start,agent(4)).
position((5,7),start,agent(5)).
position((6,15),start,agent(6)).
position((7,3),start,agent(7)).
position((8,20),start,agent(8)).
position((9,12),start,agent(9)).
position((10,5),start,agent(10)).
position((11,17),start,agent(11)).
position((12,8),start,agent(12)).
position((13,14),start,agent(13)).
position((14,1),start,agent(14)).
position((15,19),start,agent(15)).

% ---------- GOALS ----------
position((20,20),end,agent(1)).
position((19,1),end,agent(2)).
position((18,12),end,agent(3)).
position((17,6),end,agent(4)).
position((16,18),end,agent(5)).
position((15,3),end,agent(6)).
position((14,15),end,agent(7)).
position((13,9),end,agent(8)).
position((12,2),end,agent(9)).
position((11,20),end,agent(10)).
position((10,14),end,agent(11)).
position((9,4),end,agent(12)).
position((9,4),start,agent(1)).
position((8,17),end,agent(13)).
position((7,11),end,agent(14)).
position((6,1),end,agent(15)).

% ---------- WALL POSITIONS----------
position((1,5),cell,wall(1)).
position((1,9),cell,wall(1)).
position((1,14),cell,wall(1)).
position((1,18),cell,wall(1)).
position((2,3),cell,wall(1)).
position((2,7),cell,wall(1)).
position((2,12),cell,wall(1)).
position((2,16),cell,wall(1)).
position((3,6),cell,wall(1)).
position((3,11),cell,wall(1)).
position((3,15),cell,wall(1)).
position((3,19),cell,wall(1)).
position((4,2),cell,wall(1)).
position((4,8),cell,wall(1)).
position((4,13),cell,wall(1)).
position((4,17),cell,wall(1)).
position((5,4),cell,wall(1)).
position((5,11),cell,wall(1)).
position((5,16),cell,wall(1)).
position((5,20),cell,wall(1)).
position((6,6),cell,wall(1)).
position((6,10),cell,wall(1)).
position((6,13),cell,wall(1)).
position((6,18),cell,wall(1)).
position((7,8),cell,wall(1)).
position((7,15),cell,wall(1)).
position((7,19),cell,wall(1)).
position((7,5),cell,wall(1)).
position((8,3),cell,wall(1)).
position((8,10),cell,wall(1)).
position((8,14),cell,wall(1)).
position((8,18),cell,wall(1)).
position((9,6),cell,wall(1)).
position((9,9),cell,wall(1)).
position((9,16),cell,wall(1)).
position((9,19),cell,wall(1)).
position((10,2),cell,wall(1)).
position((10,8),cell,wall(1)).
position((10,12),cell,wall(1)).
position((10,17),cell,wall(1)).
position((11,4),cell,wall(1)).
position((11,9),cell,wall(1)).
position((11,13),cell,wall(1)).
position((11,18),cell,wall(1)).
position((12,5),cell,wall(1)).
position((12,11),cell,wall(1)).
position((12,16),cell,wall(1)).
position((12,19),cell,wall(1)).
position((13,3),cell,wall(1)).
position((13,7),cell,wall(1)).
position((13,12),cell,wall(1)).
position((13,17),cell,wall(1)).
position((14,6),cell,wall(1)).
position((14,10),cell,wall(1)).
position((14,14),cell,wall(1)).
position((14,18),cell,wall(1)).
position((15,8),cell,wall(1)).
position((15,12),cell,wall(1)).
position((15,16),cell,wall(1)).
position((15,20),cell,wall(1)).

% ---------- x and y dimesion----------
row(0..19).
col(0..29).

% ---------- NODES----------
node((R,C)) :- row(R), col(C).
% % ---------- EDGES ----------
% edge((1,1),(2,1)).
% edge((1,1),(1,2)).
% edge((3,1),(4,1)).
% edge((3,1),(2,1)).
% edge((5,1),(6,1)).
% edge((5,1),(4,1)).
% edge((5,1),(5,2)).
% edge((7,1),(8,1)).
% edge((7,1),(6,1)).
% edge((9,1),(10,1)).
% edge((9,1),(8,1)).
% edge((11,1),(10,1)).
% edge((13,1),(14,1)).
% edge((13,1),(13,2)).
% edge((15,1),(16,1)).
% edge((15,1),(14,1)).
% edge((17,1),(18,1)).
% edge((17,1),(16,1)).
% edge((19,1),(18,1)).
% edge((1,3),(1,2)).
% edge((1,3),(2,3)).
% edge((3,3),(2,3)).
% edge((5,3),(5,2)).
% edge((5,3),(6,3)).
% edge((5,3),(5,4)).
% edge((7,3),(8,3)).
% edge((7,3),(6,3)).
% edge((7,3),(7,4)).
% edge((9,3),(10,3)).
% edge((9,3),(8,3)).
% edge((11,3),(12,3)).
% edge((11,3),(10,3)).
% edge((11,3),(11,4)).
% edge((13,3),(13,2)).
% edge((13,3),(14,3)).
% edge((13,3),(12,3)).
% edge((13,3),(13,4)).
% edge((15,3),(14,3)).
% edge((17,3),(18,3)).
% edge((19,3),(18,3)).
% edge((19,3),(19,4)).
% edge((1,5),(1,6)).
% edge((3,5),(3,6)).
% edge((5,5),(5,4)).
% edge((5,5),(5,6)).
% edge((7,5),(7,4)).
% edge((9,5),(10,5)).
% edge((11,5),(11,4)).
% edge((11,5),(10,5)).
% edge((11,5),(11,6)).
% edge((13,5),(13,4)).
% edge((13,5),(14,5)).
% edge((15,5),(16,5)).
% edge((15,5),(14,5)).
% edge((17,5),(18,5)).
% edge((17,5),(16,5)).
% edge((19,5),(19,4)).
% edge((19,5),(18,5)).
% edge((1,7),(1,6)).
% edge((1,7),(2,7)).
% edge((1,7),(1,8)).
% edge((3,7),(3,6)).
% edge((3,7),(4,7)).
% edge((3,7),(2,7)).
% edge((5,7),(5,6)).
% edge((5,7),(4,7)).
% edge((5,7),(5,8)).
% edge((7,7),(7,8)).
% edge((9,7),(9,8)).
% edge((11,7),(11,6)).
% edge((11,7),(12,7)).
% edge((11,7),(11,8)).
% edge((13,7),(14,7)).
% edge((13,7),(12,7)).
% edge((15,7),(14,7)).
% edge((15,7),(15,8)).
% edge((17,7),(18,7)).
% edge((19,7),(18,7)).
% edge((19,7),(19,8)).
% edge((1,9),(1,8)).
% edge((1,9),(2,9)).
% edge((3,9),(2,9)).
% edge((3,9),(3,10)).
% edge((5,9),(5,8)).
% edge((5,9),(6,9)).
% edge((5,9),(5,10)).
% edge((7,9),(7,8)).
% edge((7,9),(8,9)).
% edge((7,9),(6,9)).
% edge((7,9),(7,10)).
% edge((9,9),(9,8)).
% edge((9,9),(8,9)).
% edge((9,9),(9,10)).
% edge((11,9),(11,8)).
% edge((13,9),(13,10)).
% edge((15,9),(15,8)).
% edge((15,9),(16,9)).
% edge((15,9),(15,10)).
% edge((17,9),(18,9)).
% edge((17,9),(16,9)).
% edge((17,9),(17,10)).
% edge((19,9),(19,8)).
% edge((19,9),(18,9)).
% edge((1,11),(2,11)).
% edge((3,11),(3,10)).
% edge((3,11),(2,11)).
% edge((5,11),(5,10)).
% edge((5,11),(5,12)).
% edge((7,11),(7,10)).
% edge((9,11),(9,10)).
% edge((11,11),(12,11)).
% edge((11,11),(11,12)).
% edge((13,11),(13,10)).
% edge((13,11),(12,11)).
% edge((13,11),(13,12)).
% edge((15,11),(15,10)).
% edge((17,11),(17,10)).
% edge((17,11),(18,11)).
% edge((19,11),(18,11)).
% edge((19,11),(19,12)).
% edge((1,13),(2,13)).
% edge((3,13),(4,13)).
% edge((3,13),(2,13)).
% edge((3,13),(3,14)).
% edge((5,13),(5,12)).
% edge((5,13),(6,13)).
% edge((5,13),(4,13)).
% edge((7,13),(8,13)).
% edge((7,13),(6,13)).
% edge((9,13),(10,13)).
% edge((9,13),(8,13)).
% edge((11,13),(11,12)).
% edge((11,13),(10,13)).
% edge((11,13),(11,14)).
% edge((13,13),(13,12)).
% edge((13,13),(14,13)).
% edge((13,13),(13,14)).
% edge((15,13),(14,13)).
% edge((17,13),(18,13)).
% edge((19,13),(19,12)).
% edge((19,13),(18,13)).
% edge((1,15),(2,15)).
% edge((3,15),(3,14)).
% edge((3,15),(4,15)).
% edge((3,15),(2,15)).
% edge((3,15),(3,16)).
% edge((5,15),(6,15)).
% edge((5,15),(4,15)).
% edge((7,15),(6,15)).
% edge((9,15),(10,15)).
% edge((11,15),(11,14)).
% edge((11,15),(10,15)).
% edge((13,15),(13,14)).
% edge((13,15),(14,15)).
% edge((15,15),(16,15)).
% edge((15,15),(14,15)).
% edge((15,15),(15,16)).
% edge((17,15),(18,15)).
% edge((17,15),(16,15)).
% edge((19,15),(18,15)).
% edge((1,17),(1,18)).
% edge((3,17),(3,16)).
% edge((3,17),(4,17)).
% edge((3,17),(3,18)).
% edge((5,17),(6,17)).
% edge((5,17),(4,17)).
% edge((7,17),(8,17)).
% edge((7,17),(6,17)).
% edge((9,17),(10,17)).
% edge((9,17),(8,17)).
% edge((9,17),(9,18)).
% edge((11,17),(10,17)).
% edge((13,17),(14,17)).
% edge((13,17),(13,18)).
% edge((15,17),(15,16)).
% edge((15,17),(16,17)).
% edge((15,17),(14,17)).
% edge((17,17),(18,17)).
% edge((17,17),(16,17)).
% edge((19,17),(18,17)).
% edge((1,19),(1,18)).
% edge((1,19),(2,19)).
% edge((3,19),(3,18)).
% edge((3,19),(4,19)).
% edge((3,19),(2,19)).
% edge((5,19),(6,19)).
% edge((5,19),(4,19)).
% edge((7,19),(6,19)).
% edge((9,19),(9,18)).
% edge((9,19),(10,19)).
% edge((11,19),(10,19)).
% edge((13,19),(13,18)).
% edge((13,19),(14,19)).
% edge((15,19),(16,19)).
% edge((15,19),(14,19)).
% edge((17,19),(18,19)).
% edge((17,19),(16,19)).
% edge((19,19),(18,19)).
% edge((19,19),(19,20)).
% edge((2,1),(3,1)).
% edge((1,2),(1,3)).
% edge((4,1),(5,1)).
% edge((2,1),(1,1)).
% edge((6,1),(7,1)).
% edge((4,1),(3,1)).
% edge((5,2),(5,3)).
% edge((8,1),(9,1)).
% edge((6,1),(5,1)).
% edge((10,1),(11,1)).
% edge((8,1),(7,1)).
% edge((10,1),(9,1)).
% edge((14,1),(15,1)).
% edge((13,2),(13,3)).
% edge((16,1),(17,1)).
% edge((14,1),(13,1)).
% edge((18,1),(19,1)).
% edge((16,1),(15,1)).
% edge((18,1),(17,1)).
% edge((1,2),(1,1)).
% edge((2,3),(3,3)).
% edge((2,3),(1,3)).
% edge((5,2),(5,1)).
% edge((6,3),(7,3)).
% edge((5,4),(5,5)).
% edge((8,3),(9,3)).
% edge((6,3),(5,3)).
% edge((7,4),(7,5)).
% edge((10,3),(11,3)).
% edge((8,3),(7,3)).
% edge((12,3),(13,3)).
% edge((10,3),(9,3)).
% edge((11,4),(11,5)).
% edge((13,2),(13,1)).
% edge((14,3),(15,3)).
% edge((12,3),(11,3)).
% edge((13,4),(13,5)).
% edge((14,3),(13,3)).
% edge((18,3),(19,3)).
% edge((18,3),(17,3)).
% edge((19,4),(19,5)).
% edge((1,6),(1,7)).
% edge((3,6),(3,7)).
% edge((5,4),(5,3)).
% edge((5,6),(5,7)).
% edge((7,4),(7,3)).
% edge((10,5),(11,5)).
% edge((11,4),(11,3)).
% edge((10,5),(9,5)).
% edge((11,6),(11,7)).
% edge((13,4),(13,3)).
% edge((14,5),(15,5)).
% edge((16,5),(17,5)).
% edge((14,5),(13,5)).
% edge((18,5),(19,5)).
% edge((16,5),(15,5)).
% edge((19,4),(19,3)).
% edge((18,5),(17,5)).
% edge((1,6),(1,5)).
% edge((2,7),(3,7)).
% edge((1,8),(1,9)).
% edge((3,6),(3,5)).
% edge((4,7),(5,7)).
% edge((2,7),(1,7)).
% edge((5,6),(5,5)).
% edge((4,7),(3,7)).
% edge((5,8),(5,9)).
% edge((7,8),(7,9)).
% edge((9,8),(9,9)).
% edge((11,6),(11,5)).
% edge((12,7),(13,7)).
% edge((11,8),(11,9)).
% edge((14,7),(15,7)).
% edge((12,7),(11,7)).
% edge((14,7),(13,7)).
% edge((15,8),(15,9)).
% edge((18,7),(19,7)).
% edge((18,7),(17,7)).
% edge((19,8),(19,9)).
% edge((1,8),(1,7)).
% edge((2,9),(3,9)).
% edge((2,9),(1,9)).
% edge((3,10),(3,11)).
% edge((5,8),(5,7)).
% edge((6,9),(7,9)).
% edge((5,10),(5,11)).
% edge((7,8),(7,7)).
% edge((8,9),(9,9)).
% edge((6,9),(5,9)).
% edge((7,10),(7,11)).
% edge((9,8),(9,7)).
% edge((8,9),(7,9)).
% edge((9,10),(9,11)).
% edge((11,8),(11,7)).
% edge((13,10),(13,11)).
% edge((15,8),(15,7)).
% edge((16,9),(17,9)).
% edge((15,10),(15,11)).
% edge((18,9),(19,9)).
% edge((16,9),(15,9)).
% edge((17,10),(17,11)).
% edge((19,8),(19,7)).
% edge((18,9),(17,9)).
% edge((2,11),(3,11)).
% edge((3,10),(3,9)).
% edge((2,11),(1,11)).
% edge((5,10),(5,9)).
% edge((5,12),(5,13)).
% edge((7,10),(7,9)).
% edge((9,10),(9,9)).
% edge((12,11),(13,11)).
% edge((11,12),(11,13)).
% edge((13,10),(13,9)).
% edge((12,11),(11,11)).
% edge((13,12),(13,13)).
% edge((15,10),(15,9)).
% edge((17,10),(17,9)).
% edge((18,11),(19,11)).
% edge((18,11),(17,11)).
% edge((19,12),(19,13)).
% edge((2,13),(3,13)).
% edge((4,13),(5,13)).
% edge((2,13),(1,13)).
% edge((3,14),(3,15)).
% edge((5,12),(5,11)).
% edge((6,13),(7,13)).
% edge((4,13),(3,13)).
% edge((8,13),(9,13)).
% edge((6,13),(5,13)).
% edge((10,13),(11,13)).
% edge((8,13),(7,13)).
% edge((11,12),(11,11)).
% edge((10,13),(9,13)).
% edge((11,14),(11,15)).
% edge((13,12),(13,11)).
% edge((14,13),(15,13)).
% edge((13,14),(13,15)).
% edge((14,13),(13,13)).
% edge((18,13),(19,13)).
% edge((19,12),(19,11)).
% edge((18,13),(17,13)).
% edge((2,15),(3,15)).
% edge((3,14),(3,13)).
% edge((4,15),(5,15)).
% edge((2,15),(1,15)).
% edge((3,16),(3,17)).
% edge((6,15),(7,15)).
% edge((4,15),(3,15)).
% edge((6,15),(5,15)).
% edge((10,15),(11,15)).
% edge((11,14),(11,13)).
% edge((10,15),(9,15)).
% edge((13,14),(13,13)).
% edge((14,15),(15,15)).
% edge((16,15),(17,15)).
% edge((14,15),(13,15)).
% edge((15,16),(15,17)).
% edge((18,15),(19,15)).
% edge((16,15),(15,15)).
% edge((18,15),(17,15)).
% edge((1,18),(1,19)).
% edge((3,16),(3,15)).
% edge((4,17),(5,17)).
% edge((3,18),(3,19)).
% edge((6,17),(7,17)).
% edge((4,17),(3,17)).
% edge((8,17),(9,17)).
% edge((6,17),(5,17)).
% edge((10,17),(11,17)).
% edge((8,17),(7,17)).
% edge((9,18),(9,19)).
% edge((10,17),(9,17)).
% edge((14,17),(15,17)).
% edge((13,18),(13,19)).
% edge((15,16),(15,15)).
% edge((16,17),(17,17)).
% edge((14,17),(13,17)).
% edge((18,17),(19,17)).
% edge((16,17),(15,17)).
% edge((18,17),(17,17)).
% edge((1,18),(1,17)).
% edge((2,19),(3,19)).
% edge((3,18),(3,17)).
% edge((4,19),(5,19)).
% edge((2,19),(1,19)).
% edge((6,19),(7,19)).
% edge((4,19),(3,19)).
% edge((6,19),(5,19)).
% edge((9,18),(9,17)).

% edge((10,19),(11,19)).
% edge((10,19),(9,19)).
% edge((13,18),(13,17)).
% edge((14,19),(15,19)).
% edge((16,19),(17,19)).
% edge((14,19),(13,19)).
% edge((18,19),(19,19)).
% edge((16,19),(15,19)).
% edge((18,19),(17,19)).
% edge((19,20),(19,21)).
% edge((19,21),(19,20)).
% edge((19,20),(19,19)).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% Coordinate bounds: X=0..3; Y=0..3
% Number of Agents:		2
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% ----------------------------------------------------------
% Objects
% What object exist, and what kind of object is it
% object(ObjectName,ObjectType)
% ----------------------------------------------------------


object(agent(1),agent).
object(agent(2),agent).
object(wall(1),wall).

% ----------------------------------------------------------
% Properties
% property(ObjectName, PropertyName, Value)
% What attribute does an object have, and what is its value?
% ----------------------------------------------------------
% Agent IDs
property(agent(1),id,1).
property(agent(2),id,2).

% % % ----------------------------------------------------------
% % % X and Y dimension
% % % ----------------------------------------------------------
row(0..3).
col(0..3).


% % ---------- NODES----------
node((R,C)) :- row(R), col(C).


% Agent Start and End Positions
% Agent 1: Start=(1,1), End=(3,3)
position((1,1),start,agent(1)).
position((3,3),end,agent(1)).

% Agent 2: Start=(1,3), End=(3,1)
position((1,3),start,agent(2)).
position((3,1),end,agent(2)).
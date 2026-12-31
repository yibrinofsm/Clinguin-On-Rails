% ============================================================
% FILE: flatland_generic_into_actual_encoding.lp
% ============================================================
%
% PURPOSE:
% Converts a generic Flatland instance into the actual
% Flatland fact format:
%
%   start(Train,Cell,Departure,Direction)   Direction: n, e, s, w
%   end(Train,Cell,Arrival)
%   speed(Train,Speed)
%   cell(Cell,TrackCode)                    0 = cell without a track
%
% ============================================================

#defined object/2.
#defined property/3.
#defined position/3.
#defined node/1.
#defined cell/1.
#defined nodes/2.

% ------------------------------------------------------------
% Trains
% ------------------------------------------------------------

% An object train(T) is exported under its identifier T.
actual_train(train(T),T) :- object(train(T),train).
train(T) :- actual_train(_,T).

% Departure and arrival may be stored under a long or a short name.
actual_departure(O,Dep) :- actual_train(O,_), property(O,(departure;dep),Dep).
actual_arrival(O,Arr) :- actual_train(O,_), property(O,(arrival;arr),Arr).

% Directions may be stored as Flatland numbers or as letters.
direction_letter(0,n). direction_letter(1,e). direction_letter(2,s). direction_letter(3,w).
direction_letter(D,D) :- D=(n;e;s;w).
actual_direction(O,L) :- actual_train(O,_), property(O,direction,D), direction_letter(D,L).

start(T,N,Dep,L) :- actual_train(O,T), position(N,start,O), actual_departure(O,Dep), actual_direction(O,L).
end(T,N,Arr) :- actual_train(O,T), position(N,end,O), actual_arrival(O,Arr).
speed(T,S) :- actual_train(O,T), property(O,speed,S).

% ------------------------------------------------------------
% Tracks
% ------------------------------------------------------------

cell(N,Code) :- object(O,track), property(O,code,Code), position(N,cell,O).

% Every remaining grid position is an empty cell. The grid comes from
% node/1, cell/1, or the size entered in the interface (nodes(Width,Height)).
grid_cell(N) :- node(N).
grid_cell(N) :- cell(N).
grid_cell((R,C)) :- nodes(Width,Height), R=0..Height-1, C=0..Width-1.

has_track(N) :- object(O,track), property(O,code,_), position(N,cell,O).
cell(N,0) :- grid_cell(N), not has_track(N).

% ------------------------------------------------------------
% Trains that cannot be exported completely
% ------------------------------------------------------------

exported_train(O) :- actual_train(O,T), start(T,_,_,_), end(T,_,_), speed(T,_).
actual_format_incomplete(O) :- object(O,train), not exported_train(O).

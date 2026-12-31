edge((X,Y),(X',Y')):-connected((X,Y),D,(X',Y')).

% direction/3
% what direction does this edge represent?
direction(C,C',D) :- connected(C,D,C').
% the necessary arriving directions when leaving a node" — 
% Which direction a train must have previously been heading (i.e., arrived from) in order to legally continue out along this edge.
previous(C,C',D'') :-connected(C,D,C'),position(C, cell, O), object(O, track),transition(O,(D'',D)).

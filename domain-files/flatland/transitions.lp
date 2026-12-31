% Horizontal track
transition(X,(e,e)) :- object(X,track),property(X,code,1025).
transition(X,(w,w)) :- object(X,track),property(X,code,1025).

% Vertical track

transition(X,(n,n)) :- object(X,track),property(X,code,32800).
transition(X,(s,s)) :- object(X,track),property(X,code,32800).
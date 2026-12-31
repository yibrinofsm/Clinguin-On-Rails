hyperedge(C,C',C'') :- connected(C,D,C'), connected(C',D',C''), cell(C',T), transition(T,(D,D')).

% hyperedge((X,Y),(X',Y'),(X'',Y'')):-connected((X,Y),D,(X',Y')),connected((X',Y'),D2,(X'',Y'')),object(O,track), position((X',Y'),cell,O),transition(O,(D,D2)).
node(C;C';C'') :- hyperedge(C,C',C'').

#show node/1.
#show hyperedge/3.


hyperedge((X,Y),(X',Y'),(X'',Y'')):-connected((X,Y),D,(X',Y')),connected((X',Y'),D2,(X'',Y'')),object(O,track), position((X',Y'),cell,O),transition(T,(D,D2)).
edge(C,C')  :- hyperedge(C,C',_).
edge(C',C'') :- hyperedge(_,C',C'').
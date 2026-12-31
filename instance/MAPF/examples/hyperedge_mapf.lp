hyperedge((X,Y),(X',Y'),(X'',Y'')):-connected((X,Y),D,(X',Y')),connected((X',Y'),D2,(X'',Y'')),object(O,track), position((X',Y'),cell,O),transition(O,(D,D2)).

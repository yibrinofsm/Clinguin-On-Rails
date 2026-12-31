transit_pair((N),D2):-node((N)),position(N,cell,O),object(O,track),transition(O,(_,D2)).
#show transit_pair/2.
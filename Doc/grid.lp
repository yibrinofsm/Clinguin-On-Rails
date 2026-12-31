% ---- domain parameters ----
col(0..1).
row(0..1).

% ---- nodes 
node((R,C)) :- row(R), col(C).

% ---- directional physics ----
dir(n). dir(s). dir(w). dir(e).
offset(n,-1,0).
offset(s, 1,0).
offset(w, 0,-1).
offset(e, 0, 1).
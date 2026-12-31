% Train

% If T is a train, then T is an object of type train.
object(train(T),train):-train(T).

% train(T):-object(train(T),train).

% If there is a start fact with train id T and node N, The train T starts at position N.
position(N,start,train(T)):-start(T,N,_,_).
% if a train starts at departure time Dep  then , it has a property of Departure with value Dep
property(train(T),departure,Dep):-start(T,_,Dep,_).
% if a train starts with a direction D then , it has a property of direction with value D
property(train(T),direction,D):-start(T,_,_,D).


% If there is an end fact with train id T and node N, The train T ends at position N.
position(N,end,train(T)):-end(T,N,_).

% if a train  arrives at Arr  then , it has a property of Arrival with value Arr
property(train(T),arrival,Arr):-end(T,N,Arr).   

% If the speed of train T is S, then the train has a property of speed with value S.
property(train(T),speed,S):-speed(T,S).


% Tracks
object(track(Tr),track):-cell(_,Tr).
property(track(Tr),code,Tr):-cell(_,Tr).
position((X,Y),cell,track(Tr)):-cell((X,Y),Tr).


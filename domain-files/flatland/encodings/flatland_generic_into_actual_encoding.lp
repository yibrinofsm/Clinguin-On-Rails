

% Train

% If T is an object of type train, then T is a train
train(T):-object(train(T),train).

% If a train T starts at position N, and has a property of departure with value Dep and has a property of direction with value D
start(T,N,Dep,D):-object(train(T),train),position((N),start,train(T)),property(train(T),direction,D),property(train(T),departure,Dep).
% If there is an end fact with train id T and node N, The train T ends at position N.
position(N,end,train(T)):-end(T,N,_).

% if a train  arrives at Arr  then , it has a property of Arrival with value Arr
property(train(T),arrival,Arr):-end(T,N,Arr).   

% If the speed of train T is S, then the train has a property of speed with value S.
end(T,N,Arr):-object(train(T),train),position((N),end,train(T)),property(train(T),arrival,Arr).

speed(T,S):-object(train(T),train),property(train(T),speed,S).


% Tracks

cell(N,Tr):-object(track(Tr),track),position(N,cell,track(Tr)).



\

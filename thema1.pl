% α' - αναδρομικά

vars(F, [F]) :- atom(F).
vars(neg(F), Vs) :- vars(F, Vs).
vars(and(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(or(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(imp(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(iff(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).

% β' - 

member(X, [X|_]).
member(X, [_|T]) :- member(X, T).

eval(F, A, 1) :- atom(F), member(F,A).
eval(F, A, 0) :- atom(F), \+ member(F,A).

eval(neg(F),A,V) :- eval(F,A,V1), neg2(V1,V).
eval(and(F,G),A,V) :- eval(F,A,V1), eval(G,A,V2), and3(V1,V2,V).

%na koitajw an mporw na to kanw me prajeis

and3(0,0,0).
and3(1,0,0).
and3(0,1,0).
and3(1,1,1).

neg2(0,1).
neg2(1,0).
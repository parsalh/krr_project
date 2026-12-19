% α' - αναδρομικά

vars(F, [F]) :- atom(F).
vars(neg(F), Vs) :- vars(F, Vs).
vars(and(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(or(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(imp(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(iff(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).


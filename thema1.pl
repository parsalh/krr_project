assign([], []).
assign([P|Ps], [P|A]) :- assign(Ps, A).
assign([_|Ps], A) :- assign(Ps, A).

% --- Α' ---

vars(F, [F]) :- atom(F).
vars(neg(F), Vs) :- vars(F, Vs).
vars(and(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(or(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(imp(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).
vars(iff(F,G), Vs) :- vars(F,V1), vars(G,V2), union(V1,V2,Vs).

% --- Β' ---

eval(F,A,1) :- atom(F), member(F,A).
eval(F,A,0) :- atom(F), \+ member(F,A).

eval(neg(F),A,V) :- eval(F,A,V1), neg2(V1,V).
eval(and(F,G),A,V) :- eval(F,A,V1), eval(G,A,V2), and3(V1,V2,V).
eval(or(F,G),A,V) :- eval(neg(and(neg(F),neg(G))),A,V). % or(F,G) == neg(and(neg(F),neg(G)))
eval(imp(F,G),A,V) :- eval(or(neg(F),G),A,V). % imp(F,G) == or(neg(F),G)
eval(iff(F,G),A,V) :- eval(and(imp(F,G),imp(G,F)),A,V). % iff(F,G) == and(imp(F,G),imp(G,F))

% facts - πινακες αληθειας
and3(0,0,0).
and3(1,0,0).
and3(0,1,0).
and3(1,1,1).

neg2(0,1).
neg2(1,0).

% --- Γ' ---

model(F,A) :- vars(F, Vs), assign(Vs,A), eval(F,A,1).

% A ειναι μοντελο του KB1 and KB2 and ... and KBn and neg(F)
countermodel(KB,F,A) :- conj(KB,F,V), model(V,A).

conj([],F,neg(F)).
conj([G|Gs],F,and(G,Rest)) :-
    conj(Gs,F,Rest).

entails(KB,F) :- \+ countermodel(KB,F,_). % το KB συνεπαγεται τον F οταν δεν υπαρχει αντιπαραδειγμα
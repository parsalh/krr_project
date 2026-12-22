% facts

room(lobby). 
room(lab_a). 
room(lab_b). 
room(store). 
room(cold).

corridor(lobby, lab_a). 
corridor(lobby, lab_b).
corridor(lobby, store). 
corridor(store, cold).

target(acid, lab_a). 
target(base, lab_b).
target(enzyme, cold). 
target(culture, lab_b).

incompatible(acid, base).
conflict(acid, enzyme).
conflict(culture, enzyme).

start(st(lobby, [at(acid,store), at(base,store),at(enzyme,lab_a), at(culture,cold)])).

% διαδρομοι και στις 2 κατευθυνσεις
adjacent(R1,R2) :- corridor(R1,R2).
adjacent(R1,R2) :- corridor(R2,R1).
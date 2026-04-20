del_min([H|T],R):-
    del_min_fw([H|T], H, _, R).

prepend_if_ne(H,H, R, R):- !.
prepend_if_ne(H,_,R,[H|R]).

del_min_fw([H|T], Mp, M, R2):- 
    H=<Mp, !, del_min_fw(T,H,M,R),
    prepend_if_ne(H,M,R,R2).
del_min_fw([H|T], Mp, M, [H|R]):- 
    del_min_fw(T, Mp, M, R).
del_min_fw([], Mp, Mp, []).

max(A,B,A):- A>=B, !.
max(_,B,B).

%count_atomic(L,R)
count_atomic([],0).
count_atomic([H|T],R):-
    atomic(H), !,
    count_atomic(T, R1),
    R is R1 + 1.
count_atomic([H|T], R):-
    count_atomic(H,R1),
    count_atomic(T,R2),
    R3 is R1 + R2,
    max(R3, R2, R).

%sum_atomic(L,R)
sum_atomic([],0).
sum_atomic([H|T],R):-
    atomic(H), !,
    sum_atomic(T,R1),
    R is R1 + H.
sum_atomic([H|T],R):-
    sum_atomic(H,R1),
    sum_atomic(T,R2),
    R is R1+R2.

%replace(X,Y<L,R)
replace(_,_,[],[]):- !.
replace(X,Y,[X|T],[Y|R]):-
	!,
    replace(X,Y,T,R).
replace(X,Y,[H|T],[R1|R2]):-
    is_list(H), !,
    replace(X,Y,H,R1),
    replace(X,Y,T,R2).
replace(X,Y,[H|T],[H|R]):-
    replace(X,Y,T,R).



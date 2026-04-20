%sel_sort_max(L, R)
sel_sort_max(L, [M|R]):- max1(L, M), delete1(M,L,L1), sel_sort_max(L1,R).
sel_sort_max([],[]).
delete1(X,[X|T], T):- !.
delete1(X,[H|T],[H|R]):- delete1(X,T,R).
delete1(_,[],[]).
max1([H|T],M):- max1(T,M), M>H, !.
max1([H|_],H).

%bubble_sort_fixed(L,K,R)
bubble_sort_fixed(L,K,R):-
    K > 0,
    one_pass(L,R1,F),
    nonvar(F), !,
    K1 is K-1,
    bubble_sort_fixed(R1,K1,R).
bubble_sort_fixed(L,_,L).
one_pass([H1,H2|T],[H2|R],F):-
    H1 > H2, !,
    F = 1,
    one_pass([H1|T],R,F).
one_pass([H1|T],[H1|R],F):-
    one_pass(T,R,F).
one_pass([X],[X],_).
one_pass([],[],_).

%sort_chars([e,t,a,v,f],L)
%suggestion: use the char_code/2 built-in
perm_sort(L,R):- perm(L, R), is_ordered(R), !.
perm(L, [H|R]):- append(A, [H|T], L), append(A, T, L1), perm(L1, R).
perm([], []).
is_ordered([H1, H2|T]):- H1 =< H2, is_ordered([H2|T]).
is_ordered([_]). 
sort_chars(L,R):-
    perm(L,R),
    is_ordered_chars(R), !.
is_ordered_chars([H1,H2|T]):-
    char_code(H1,C1),
    char_code(H2,C2),
    C1 =< C2,
    is_ordered_chars([H2|T]).
is_ordered_chars([_]).
is_ordered_chars([]).


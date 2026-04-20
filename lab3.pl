% add_first(X, L, R)
add_first(X,L,[X|L]).
%add_first(X,L,R):- R=[X|L].

% append3(L1,L2,L3,R). 
append3([],[],L,L).
append3([H1|T1],L2,L3,[H1|R]) :-
    append3(T1,L2,L3,R).
append3([],[H2|T2],L3,[H2|R]) :-
    append3([],T2,L3,R).

% sum(L, S).
sum_bw([],0).
sum_bw([H|T],R) :-
    sum_bw(T,S),
    R is S + H.

sum_fw(L,S) :-
    sum_fw_acc(L,0,S).

sum_fw_acc([], S, S).
sum_fw_acc([H|T], S, R) :-
    Acc is S + H,
    sum_fw_acc(T, Acc, R).

separate_parity(L,E,O) :-
	separate_parity_acc(L,[],[],E,O).

% separate_parity(L,E,O)
even(N) :-
    0 is N mod 2.
odd(N) :-
    1 is N mod 2.
separate_parity_acc([],EAcc,OAcc,EAcc,OAcc).
separate_parity_acc([H|T],EAcc,OAcc,E,O) :-
    even(H),
    separate_parity_acc(T,[H|EAcc],OAcc,E,O).
separate_parity_acc([H|T],EAcc,OAcc,E,O) :-
    odd(H),
    separate_parity_acc(T,EAcc,[H|OAcc],E,O).

separate_parity_bw([],[],[]).
separate_parity_bw([H|T],[H|ET],O) :-
    separate_parity_bw(T,ET,O),
    even(H).
separate_parity_bw([H|T],E,[H|OT]) :-
    separate_parity_bw(T,E,OT),
    odd(H).

% remove_duplicates(L, R).
remove_duplicates([],[]).
remove_duplicates([H|T], [H|R]) :-
    remove_duplicates(T, R),
    not(member(H, R)).
remove_duplicates([H|T], R) :-
    remove_duplicates(T, R),
    member(H, R).


% replace_all(FROM, TO, L, R).
replace_all(_, _, [], []).
replace_all(H, TO, [H|T], [TO|R]) :-
    replace_all(H, TO, T, R).
replace_all(FROM, TO, [H|T], [H|R]) :-
    replace_all(FROM, TO, T, R),
    FROM \= H.


% drop_k(L, K, R).
drop_k(L, K, R) :-
    drop_k_h(L, K, 0, R).

drop_k_h([], _, _, []).
drop_k_h([H|T], K, POS, R) :-
    POS1 is POS + 1,
    drop_k_h(T, K, POS1, R),
    0 is H mod K.
drop_k_h([H|T], K, POS, [H|R]) :-
    POS1 is POS + 1,
    drop_k_h(T, K, POS1, R).

drop_k2([], _, []).
drop_k2(L, 0, L).
drop_k2([_|T], K, R) :-
    K1 is K - 1,
    drop_k(T, K1, R).

% remove_consecutive_duplicates(L,R)
remove_consecutive_duplicates([], []).
remove_consecutive_duplicates([H], [H]).
remove_consecutive_duplicates([H1|[H1|T]], R) :-
    remove_consecutive_duplicates([H1|T], R).
remove_consecutive_duplicates([H1|[H2|T]], [H1|R]) :-
    remove_consecutive_duplicates([H2|T], R),
    H1 \= H2.
        
% pack_consecutive_duplicates(L, R)
pack_consecutive_duplicates(L, R) :-
	pack_helper(L, [], [], R).

pack_helper([], Acc, R, [Acc|R]).
pack_helper([H], Acc, Res, R) :-
    pack_helper([], [H|Acc], Res, R).
pack_helper([H1|[H1|T]], Acc, Res, R) :-
    pack_helper([H1|T], [H1|Acc], Res, R).
pack_helper([H1|[H2|T]], Acc, Res, R) :-
    pack_helper([H2|T], [], [[H1|Acc]|Res], R).
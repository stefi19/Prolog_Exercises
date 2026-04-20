union([], L, L).
union([H|T], L2, R) :- member(H, L2), !, union(T, L2, R).
union([H|T], L2, [H|R]) :- union(T, L2, R).

intersect([],_,[]).
intersect([H1|T1],L2,[H1|R]):- member(H1, L2), !, intersect(T1,L2,R).
intersect([_|T1],L2,R):- intersect(T1,L2,R).

diff([],_,[]).
diff([H1|T1], L2, [H1|R]):- not(member(H1,L2)), !, diff(T1,L2,R).
diff([_|T1],L2,R):- diff(T1,L2,R).

diff2([],_,[]).
diff2([H1|T1], L2, R):- member(H1,L2), !, diff2(T1,L2,R).
diff2([H1|T1],L2,[H1|R]):- diff2(T1,L2,R).

min_fw([], Mp, M) :- M=Mp.
min_fw([H|T], Mp, M) :- H<Mp, !, min_fw(T, H, M).
min_fw([_|T], Mp, M) :- min_fw(T, Mp, M).

del_min([], []).
del_min([H|T], R) :- min_fw(T, H, M), H = M, !, del_min(T, R).
del_min([H|T], [H|R]) :- del_min(T, R).

max_fw([], Mp, M) :- M=Mp.
max_fw([H|T], Mp, M) :- H>Mp, !, max_fw(T, H, M).
max_fw([_|T], Mp, M) :- max_fw(T, Mp, M).

del_max([], []).
del_max([H|T], R) :- max_fw(T, H, M), H = M, !, del_max(T, R).
del_max([H|T], [H|R]) :- del_max(T, R).

% del_min1([],_,[]).
% del_min1([H|T], Min, R):- H<Min, !, del_min1(T,H,[H|R]).
% del_min1([H|T], Min, R):- H>=Min, !, del_min1(T,Min,R).

% del_max1([],_,[]).
% del_max1([H|T], Max, [H|R]):- H>Max, !, del_max1(T,H, R).
% del_max1([H|T], Max, R):- H<=Max, !, del_max1(T,Max,R).

del_min1([],_,[]).
del_min1([H|T], Min, R):-  H < Min, !, del_min1(T, H, R1), R = [Min|R1].
del_min1([H|T], Min, R):-  H =:= Min, !, del_min1(T, Min, R).
del_min1([H|T], Min, [H|R]):- del_min1(T, Min, R).

del_max1([],_,[]).
del_max1([H|T], Max, R):- H > Max, !, del_max1(T, H, R1), R = [Max|R1].
del_max1([H|T], Max, R):-  H =:= Max, !, del_max1(T, Max, R).
del_max1([H|T], Max, [H|R]):- del_max1(T, Max, R).


% count_singles(L,R)
count_singles(L,R):-
    count_singles_helper(L, [], 0, R).

count_singles_helper([], _, AccC, AccC).
count_singles_helper([H|T], AccL, AccC, R):-
    not(member(H,T)),
    not(member(H,AccL)),!,
    AccC1 is AccC + 1,
    count_singles_helper(T, [H|AccL], AccC1, R).
count_singles_helper([H|T], AccL, AccC, R):-
    count_singles_helper(T, [H|AccL], AccC, R).


% delete_all_duplicates(L, R)
delete_all_duplicates(L, R):-
    delete_all_duplicates_helper(L, [], R).
delete_all_duplicates_helper([], _, []).
delete_all_duplicates_helper([H|T], Seen, R):-
    member(H, T),
    delete_all_duplicates_helper(T, [H|Seen], R).
delete_all_duplicates_helper([H|T], Seen, R):-
    member(H, Seen),
    delete_all_duplicates_helper(T, Seen, R).
delete_all_duplicates_helper([H|T], Seen, [H|R]):-
    not(member(H, T)),
    not(member(H, Seen)),
    delete_all_duplicates_helper(T, [H|Seen], R).


%union(A,B,R)
union([],B,B).
union([H|T], B, R):-
    member(H,B),!,
    union(T,B,R).
union([H|T], B, [H|R]):-
    union(T,B,R).
    
intersect([],_,[]).
intersect([H|T], B, [H|R]):-
    member(H,B), !,
    intersect(T,B,R).
intersect([_|T], B, R):-
    intersect(T,B,R).

difference([],_,[]).
difference([H|T], B, R):-
    member(H,B), 
    difference(T,B,R).
difference([H|T], B, [H|R]):-
    difference(T,B,R).
    
% longest_common_sublist(L1, L2, R)
longest_common_sublist(L1, L2, R):-
    findall(S, (sublist(L1, S), sublist(L2, S)), All),
    longest_list(All, R).

% sublist(L, S) = S is a contiguous sublist of L
sublist(L, S):-
    append(_, T, L),
    append(S, _, T),
    S \= [].

% longest_list(ListOfLists, R)
longest_list([L], L).
longest_list([H|T], R):-
    longest_list(T, R1),
    length(H, LenH),
    length(R1, LenR1),
    LenH >= LenR1,
    R = H.
longest_list([H|T], R):-
    longest_list(T, R1),
    length(H, LenH),
    length(R1, LenR1),
    LenH < LenR1,
    R = R1.  
tree1( t(6, t(4,t(2,nil,nil),t(5,nil,nil)), t(9,t(7,nil,nil),nil)) ).
tree2( t(8, t(5, nil, t(7, nil, nil)), t(9, nil, t(11, nil, nil))) ).

% left sub-tree, key, right sub-tree (order in append)
inorder(t(K,L,R), List):-
 inorder(L,LL),
 inorder(R,LR),
 append(LL, [K|LR], List).
inorder(nil, []).
% key, left sub-tree, right sub-tree (order in append)
preorder(t(K,L,R), List):-
 preorder(L,LL),
 preorder(R, LR),
 append([K|LL], LR, List).
preorder(nil, []).
% left sub-tree, right sub-tree, key (order in appends)
postorder(t(K,L,R), List):-
 postorder(L,LL),
 postorder(R, LR),
 append(LL, LR,R1),
 append(R1, [K], List).
postorder(nil, []).

% wrapper
pretty_print(T):- pretty_print(T, 0).
% predicate that prints the tree
pretty_print(nil, _).
pretty_print(t(K,L,R), D):-
 D1 is D+1,
 pretty_print(L, D1),
 print_key(K, D),
 pretty_print(R, D1).
% print_key/2 prints key K at D tabs from the left margin
% and inserts a new line (through nl)
print_key(K, D):- D>0, !, D1 is D-1, tab(8), print_key(K, D1).
print_key(K, _):- write(K), nl.

search_key(Key, t(Key, _, _)):- !.
search_key(Key, t(K, L, _)):- Key<K, !, search_key(Key, L).
search_key(Key, t(_, _, R)):- search_key(Key, R).

insert_key(Key, nil, t(Key, nil, nil)). % insert key in tree
insert_key(Key, t(Key, L, R), t(Key, L, R)):- !. % key already exists
insert_key(Key, t(K,L,R), t(K,NL,R)):- Key<K,!,insert_key(Key,L,NL).
insert_key(Key, t(K,L,R), t(K,L,NR)):- insert_key(Key, R, NR).

delete_key(Key, t(Key, L, nil), L):- !.
delete_key(Key, t(Key, nil, R), R):- !.
delete_key(Key, t(Key, L, R), t(Pred,NL,R)):- !, get_pred(L,Pred,NL).
delete_key(Key, t(K,L,R), t(K,NL,R)):- Key<K, !, delete_key(Key,L,NL).
delete_key(Key, t(K,L,R), t(K,L,NR)):- delete_key(Key,R,NR).
% search for the predecessor node
get_pred(t(Pred, L, nil), Pred, L):-!.
get_pred(t(Key, L, R), Pred, t(Key, L, NR)):- get_pred(R, Pred, NR).

get_succ(t(Succ, nil, R), Succ, R) :- !.
get_succ(t(Key, L, R), Succ, t(Key, NL, R)) :-
	get_succ(L, Succ, NL).
% delete_key_succ(Key, Tree, Result)
delete_key_succ(_, nil, nil).
delete_key_succ(Key, t(Key, nil, R), R) :- !.
delete_key_succ(Key, t(Key, L, nil), L) :- !.
delete_key_succ(Key, t(Key, L, R), t(Succ, L, NewR)) :-
	get_succ(R, Succ, NewR), !.
delete_key_succ(Key, t(K, L, R), t(K, NL, R)) :-
	Key < K, !,
	delete_key_succ(Key, L, NL).
delete_key_succ(Key, t(K, L, R), t(K, L, NR)) :-
	delete_key_succ(Key, R, NR).

height(nil, 0).
height(t(_, L, R), H):-
 height(L, H1),
 height(R, H2),
 max(H1, H2, H3),
 H is H3+1.
max(A, B, A):-A>B, !.
max(_, B, B).

binary_tree(t(6, t(4,t(2,nil,nil),t(5,nil,nil)), t(9,t(7,nil,nil),nil))).
ternary_tree(t(6, t(4, t(2, nil, nil, nil), nil, t(5, nil, nil, nil)), t(7, nil, nil, nil), t(9, t(8, nil,
nil, nil), nil, nil))).

% pretty print for ternary trees
pretty_print_ternary(T) :- pretty_print_ternary(T, 0).
pretty_print_ternary(nil, _).
pretty_print_ternary(t(K, L, M, R), D) :-
	D1 is D + 1,
	pretty_print_ternary(R, D1),
	pretty_print_ternary(M, D1),
	print_key(K, D),
	pretty_print_ternary(L, D1).

% ternary_height(Tree, H)
ternary_height(nil, 0).
ternary_height(t(_, L, M, R), H) :-
	ternary_height(L, HL),
	ternary_height(M, HM),
	ternary_height(R, HR),
	max(HL, HM, HLM),
	max(HLM, HR, Hmax),
	H is Hmax + 1.

% preorder3(T, List) -- Root, Left, Middle, Right
preorder3(nil, []).
preorder3(t(K, L, M, R), List) :-
	preorder3(L, LL),
	preorder3(M, LM),
	preorder3(R, LR),
	append(LL, LM, LLM),
	append(LLM, LR, Tail),
	List = [K|Tail].
% inorder3(T, List) -- Left, Root, Middle, Right
inorder3(nil, []).
inorder3(t(K, L, M, R), List) :-
	inorder3(L, LL),
	inorder3(M, LM),
	inorder3(R, LR),
	append(LL, [K|LM], Temp),
	append(Temp, LR, List).
% postorder3(T, List) -- Left, Middle, Right, Root
postorder3(nil, []).
postorder3(t(K, L, M, R), List) :-
	postorder3(L, LL),
	postorder3(M, LM),
	postorder3(R, LR),
	append(LL, LM, LLM),
	append(LLM, LR, LLMR),
	append(LLMR, [K], List).

% leaf_list(Tree, Leaves)
leaf_list(nil, []).
leaf_list(t(K, nil, nil), [K]).
leaf_list(t(_, L, R), List) :-
	leaf_list(L, LL),
	leaf_list(R, LR),
	append(LL, LR, List).

% internal_list(Tree, Internals)
internal_list(nil, []).
internal_list(t(_, nil, nil), []).
internal_list(t(K, L, R), List) :-
    internal_list(L, LL),
    internal_list(R, LR),
    append(LL, [K|LR], List).

% same_depth(Tree, Depth, Nodes)
same_depth(nil, _, []).
same_depth(t(K, _, _), 1, [K]).
same_depth(t(_, L, R), D, Nodes) :-
	D > 1,
	D1 is D - 1,
	same_depth(L, D1, NL),
	same_depth(R, D1, NR),
	append(NL, NR, Nodes).

% diam(Tree, D)
diam(nil, 0).
diam(t(_, L, R), D) :-
	diam(L, DL),
	diam(R, DR),
	height(L, HL),
	height(R, HR),
	Cross is HL + HR + 1,
	max(DL, DR, M1),
	max(M1, Cross, D).

% symmetric(Tree)
symmetric(nil).
symmetric(t(_, L, R)) :- mirror(L, R).

mirror(nil, nil).
mirror(t(_, L1, R1), t(_, L2, R2)) :-
	mirror(L1, R2),
	mirror(R1, L2).

symmetric_iter(nil).
symmetric_iter(t(_, L, R)) :- mirror_iter(L, R).

mirror_iter(A, B) :- mirror_stack([(A,B)]).

mirror_stack([]).
mirror_stack([(nil,nil)|Rest]) :-
	mirror_stack(Rest).
mirror_stack([(nil, t(_,_,_))|_]) :-
	!, fail.
mirror_stack([(t(_,_,_), nil)|_]) :-
	!, fail.
mirror_stack([(t(_, AL, AR), t(_, BL, BR)) | Rest]) :-
	mirror_stack([(AL,BR),(AR,BL) | Rest]).




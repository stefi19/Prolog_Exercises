% The woman/1 predicate – remember /x specifies the arity as ‚x’
woman(ana).
woman(sara).
woman(ema).
woman(maria).
woman(dorina).
woman(irina).
woman(carmen).

% The man/1 predicate
man(andrei).
man(george).
man(alex).
man(sergiu).
man(marius).
man(mihai).

% The parent/2 predicate
parent(maria, ana). % maria is the parent of ana
parent(george, ana). % george is the parent of ana
parent(maria, andrei).
parent(george, andrei).
parent(marius, maria).
parent(sergiu, mihai).
parent(irina, carmen).
parent(irina, george).
parent(mihai, carmen).
parent(mihai, george).
parent(alex, ema).
parent(george, ana).
parent(alex, sara).
parent(maria, andrei).
parent(dorina, maria).

% The mother/2 predicate – based on the parent and woman predicates
% X is the mother of Y, if X is a woman and X is the parent of Y
mother(X,Y) :- woman(X), parent(X,Y).
father(X,Y) :- man(X), parent(X,Y).
sibling(X,Y) :- parent(Z,X), parent(Z,Y), X\=Y.
sister(X,Y) :- sibling(X,Y), woman(X).
brother(X,Y) :- sibling(X,Y), man(X).
aunt(X,Y) :- sister(X,Z), parent(Z,Y).
uncle(X,Y) :- brother(X,Z), parent(Z,Y).
grandmother(X,Y) :- woman(X), parent(X,Z), parent(Z,Y).
grandfather(X,Y) :- man(X), parent(X,Z), parent(Z,Y).
ancestor(X,Y) :- parent(X,Z), ancestor(Z,Y).
ancestor(X,Y) :- parent(X,Y).

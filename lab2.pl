gcd1(X,X,X). % The third parameter is the result of GCD
gcd1(X,Y,Z) :- X>Y, Diff is X-Y, gcd1(Diff,Y,Z).
gcd1(X,Y,Z) :- X<Y, Diff is Y-X, gcd1(X,Diff,Z).
lcm(X,Y,Z) :- gcd1(X,Y,R), Z is X*Y/R.

triangle(X,Y,Z) :- X>0, Y>0, Z>0, X+Y>Z, X+Z>Y, Y+Z>X.

delta(A, B, C, R) :- R is (B*B)-(4*A*C).
solve(A, B, C, X) :- delta(A,B,C,R), X1 is ((-1 * B) + sqrt(R))/(2*A), X2 is ((-1 *B) - sqrt(R))/(2*A), X=(X1,X2).

% power(X, Y, Z)
power(X,Y,Z):-
    power_fw(X,Y,1,Z).
power_fw(_, 0, Acc, Acc).
power_fw(X, Y, Acc, R) :-
    Y > 0,
    Y1 is Y - 1,
    Acc1 is Acc * X,
    power_fw(X, Y1, Acc1, R).

power_bw(_, 0, 1).
power_bw(X, Y, R) :-
    Y > 0,
    Y1 is Y - 1,
    power_bw(X, Y1, R1),
    R is X * R1.


%fib(N,X)
fib(0,0).
fib(1,1).
fib(N,X):-
   N1 is N-1,
   N2 is N-2,
   fib(N1, X1),
   fib(N2, X2),
   X is X1+X2.


%fib1(N,X)
fib1(N,X):-
    fib2(N,0,1,X).
    
fib2(0,X1,_,X1).
fib2(N,X1,X2,X):-
    X3 is X1+X2,
    N1 is N-1,
    fib2(N1,X2,X3,X).

%for(X,Y,Z)
for(_,Y,Z):-
    Y is Z*(Z+1)/2.

for_bw(0,0).
for_bw(In, Out):-
    In1 is In-1,
    for_bw(In1, Out1),
    Out is Out1+In.

% while(Low, High, Sum)
while(Low,Low,0).
while(Low, High, Sum):-
    High1 is High-1,
    while(Low,High1,Sum1),
    Sum is Sum1+High1.

%dowhile(Low,High,Sum)
dowhile(Low, High, Sum) :-
    dowhile_acc(Low, High, 0, Sum).
dowhile_acc(High,High,Acc,Acc).
dowhile_acc(Low, High, Acc, Sum) :-
    Acc1 is Acc + Low,
    Low1 is Low + 1,
    dowhile_acc(Low1, High, Acc1, Sum).




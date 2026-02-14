% ---------- Count digits ----------
count_digits(0,0).
count_digits(N,Count) :-
    N > 0,
    N1 is N // 10,
    count_digits(N1,C1),
    Count is C1 + 1.

% ---------- Power (recursive) ----------
power(_,0,1).
power(X,Y,R) :-
    Y > 0,
    Y1 is Y - 1,
    power(X,Y1,R1),
    R is R1 * X.

% ---------- Sum of digits^power ----------
sum_armstrong(0,_,0).
sum_armstrong(N,D,S) :-
    N > 0,
    Digit is N mod 10,
    N1 is N // 10,
    sum_armstrong(N1,D,S1),
    power(Digit,D,P),
    S is S1 + P.

% ---------- Check Armstrong ----------
armstrong(N) :-
    count_digits(N,D),
    sum_armstrong(N,D,S),
    N =:= S.

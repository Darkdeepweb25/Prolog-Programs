% ---------- SUM ----------
sum(A,B,Result) :-
    Result is A + B.

% ---------- SUBTRACTION ----------
subtract(A,B,Result) :-
    Result is A - B.

% ---------- MULTIPLICATION ----------
multiply(A,B,Result) :-
    Result is A * B.

% ---------- DIVISION ----------
divide(A,B,Result) :-
    B \= 0,
    Result is A / B.

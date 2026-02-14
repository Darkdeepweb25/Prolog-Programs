% -------- FACTS --------
parent(pam,bob).
parent(tom,bob).
parent(tom,liz).
parent(bob,ann).
parent(bob,pat).
parent(pat,jim).

female(pam).
female(liz).
female(pat).
female(ann).

male(tom).
male(bob).
male(jim).

husband(tom,pam).
husband(peter,pat).

wife(pam,tom).
wife(pat,peter).

sex(pam,feminine).
sex(tom,masculine).
sex(bob,masculine).

% -------- RULES --------
offspring(Y,X) :- parent(X,Y).

mother(X,Y) :-
    parent(X,Y),
    female(X).

father(X,Y) :-
    parent(X,Y),
    male(X).

haschild(X) :-
    parent(X,_).

sister(X,Y) :-
    parent(Z,X),
    parent(Z,Y),
    female(X),
    X \== Y.

brother(X,Y) :-
    parent(Z,X),
    parent(Z,Y),
    male(X),
    X \== Y.

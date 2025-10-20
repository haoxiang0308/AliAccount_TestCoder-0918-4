% База фактов о семье (Family facts database in Prolog)

% Родители (Parents)
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, olga).
parent(maria, dmitriy).
parent(ivan, ekaterina).
parent(ivan, alexey).
parent(ivan, svetlana).
parent(olga, nikolay).
parent(olga, elena).
parent(dmitriy, tatyana).
parent(ekaterina, oleg).
parent(ekaterina, irina).
parent(alexey, viktor).
parent(alexey, natalya).
parent(svetlana, pavel).
parent(svetlana, marina).

% Муж/жена (Married couples)
married(anna, petr).
married(maria, sergey).
married(ivан, natalya).
married(olga, andrey).
married(dmitriy, eva).
married(ekaterina, vladimir).
married(alexey, lyudmila).
married(svetlana, boris).

% Правила (Rules)
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).

% Пол (Gender)
male(petr).
male(ivan).
male(dmitriy).
male(alexey).
male(nikolay).
male(oleg).
male(viktor).
male(pavel).
male(sergey).
male(vladimir).
male(boris).
male(andrey).

female(anna).
female(maria).
female(ekaterina).
female(svetlana).
female(olga).
female(elena).
female(irina).
female(natalya).
female(marina).
female(eva).
female(evа).
female(lyudmila).
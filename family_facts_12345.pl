% База фактов о семье (Family facts base in Prolog)

% Предикаты для обозначения родителей
% parent(X, Y) означает, что X - родитель Y
parent(anna, maria).
parent(anna, ivan).
parent(pavel, maria).
parent(pavel, ivan).
parent(maria, dmitry).
parent(maria, elena).
parent(ivан, alexei).
parent(ivан, svetlana).
parent(dmitry, oleg).
parent(dmitry, natalia).
parent(elena, viktor).
parent(alexei, tatyana).

% Предикаты для обозначения пола
% male(X) - X - мужчина
% female(X) - X - женщина
male(pavel).
male(ivан).
male(dmitry).
male(oleg).
male(viktor).
female(anna).
female(maria).
female(elena).
female(svetlana).
female(natalia).
female(tatyana).

% Правила для определения отношений
% father(X, Y) - X - отец Y
father(X, Y) :- parent(X, Y), male(X).

% mother(X, Y) - X - мать Y
mother(X, Y) :- parent(X, Y), female(X).

% child(X, Y) - X - ребенок Y
child(X, Y) :- parent(Y, X).

% son(X, Y) - X - сын Y
son(X, Y) :- child(X, Y), male(X).

% daughter(X, Y) - X - дочь Y
daughter(X, Y) :- child(X, Y), female(X).

% grandparent(X, Y) - X - бабушка/дедушка Y
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% grandfather(X, Y) - X - дедушка Y
grandfather(X, Z) :- grandparent(X, Z), male(X).

% grandmother(X, Y) - X - бабушка Y
grandmother(X, Z) :- grandparent(X, Z), female(X).

% sibling(X, Y) - X и Y - братья или сестры
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% brother(X, Y) - X - брат Y
brother(X, Y) :- sibling(X, Y), male(X).

% sister(X, Y) - X - сестра Y
sister(X, Y) :- sibling(X, Y), female(X).
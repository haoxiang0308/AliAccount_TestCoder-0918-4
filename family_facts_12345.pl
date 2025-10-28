% База фактов Prolog о семье
% Родители и дети
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Пол
male(tom).
male(bob).
male(jim).
female(pam).
female(liz).
female(ann).
female(pat).

% Супруги
married(pam, tom).
married(tom, pam).
married(bob, ann).
married(ann, bob).

% Правила
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
father(Father, Child) :- parent(Father, Child), male(Father).
grandparent(Grandparent, Grandchild) :- parent(Grandparent, X), parent(X, Grandchild).
grandmother(Grandmother, Grandchild) :- grandparent(Grandmother, Grandchild), female(Grandmother).
grandfather(Grandfather, Grandchild) :- grandparent(Grandfather, Grandchild), male(Grandfather).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
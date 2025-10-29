% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mary, bob).
parent(mary, pam).
parent(pam, pat).
parent(pam, jim).

% 定义父子关系规则
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(mary).
female(liz).
female(pat).
female(ann).
female(pam).

% 定义祖先关系（更通用的规则）
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义孙子/孙女关系
grandchild(X, Y) :- grandparent(Y, X).

% 定义曾祖孙关系（可选的扩展）
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).
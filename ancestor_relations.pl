% 定义父子关系 (parent/2)
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖孙关系规则 (grandparent/2)
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系规则 (ancestor/2) - 更通用的关系
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).
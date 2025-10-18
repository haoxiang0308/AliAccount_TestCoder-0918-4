% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系规则（更通用的版本，可以处理任意代际）
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 定义孙子/孙女关系（祖先关系的反向）
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义祖孙关系（无论方向）
grand_relation(X, Z) :-
    grandparent(X, Z).

grand_relation(X, Z) :-
    grandchild(X, Z).
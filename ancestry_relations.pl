% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系 (祖父或祖母)
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义祖父关系 (仅男性)
grandfather(X, Z) :-
    grandparent(X, Z),
    X = tom ; X = bob.  % 假设tom和bob是男性

% 定义祖母关系 (仅女性)
grandmother(X, Z) :-
    grandparent(X, Z),
    X = liz ; X = ann ; X = pat.  % 假设liz, ann, pat是女性

% 定义祖先关系 (更广泛的定义，包括父母、祖父母等)
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).
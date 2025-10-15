% 定义父子关系的基本事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的父亲或母亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖先关系：X是Z的祖先如果X直接是Z的父辈，或者X是Z父辈的祖先
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).

% 定义孙子/孙女关系：如果Z是X的祖先，则X是Z的孙子/孙女
grandchild(X, Z) :- ancestor(Z, X).

% 定义男性和女性的基本事实（用于祖父/祖母关系）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 通用祖孙关系：如果X是Y的祖先或Y是X的祖先，则他们有祖孙关系
has_grand_relation(X, Y) :- ancestor(X, Y), X \= Y.
has_grand_relation(X, Y) :- ancestor(Y, X), X \= Y.
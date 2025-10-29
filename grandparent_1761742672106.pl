% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖孙关系规则
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系的递归规则（更通用的版本）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).
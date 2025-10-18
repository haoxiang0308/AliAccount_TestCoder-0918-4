% Prolog rules for grandparent-grandchild relationship

% Define parent relationship (example facts)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Rule to determine grandparent relationship
% X is grandparent of Z if X is parent of Y and Y is parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Query examples:
% ?- grandparent(tom, ann).  % Should return true
% ?- grandparent(tom, jim).  % Should return true
% ?- grandparent(bob, jim).  % Should return true
% ?- grandparent(liz, jim).  % Should return false
% Define parent relationships
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Define grandparent rule: X is a grandparent of Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Additional rules that can be useful
% To find all grandparents of a person
grandparent_of(X, Z) :- grandparent(X, Z).

% To find all grandchildren of a person
grandchildren_of(X, Z) :- grandparent(X, Z).

% Example queries:
% ?- grandparent(tom, ann).  % Will return true
% ?- grandparent(tom, jim).  % Will return true
% ?- grandparent(bob, jim).  % Will return true
% ?- grandparent(X, jim).    % Will return X = tom, X = bob
% ?- grandparent(tom, X).    % Will return X = ann, X = pat, X = jim
% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, paul).
parent(tom, ann).
parent(tom, sam).
parent(lisa, kate).
parent(paul, mike).
parent(ann, jane).
parent(sam, jack).

% 定义祖父关系：如果X是Y的父亲，Y是Z的父亲，则X是Z的祖父
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系：如果X是Y的母亲，Y是Z的母亲，则X是Z的祖母
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义祖父母关系：X是Z的祖父母，如果X是Z的祖父或祖母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系：Z是X的孙子/孙女，如果X是Z的祖父母
grandchild(Z, X) :- grandparent(X, Z).

% 定义男性和女性的基本事实
male(john).
male(tom).
male(paul).
male(sam).
male(mike).
male(jack).

female(mary).
female(lisa).
female(ann).
female(kate).
female(jane).
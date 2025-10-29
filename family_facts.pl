% База фактов о семье (Family facts database in Russian)

% Предикаты для родителей
parent(peter, john).
parent(peter, mary).
parent(mary, ann).
parent(mary, tom).
parent(john, lisa).
parent(jane, john).
parent(jane, mary).
parent(bob, ann).
parent(bob, tom).
parent(lisa, kate).

% Предикаты для мужчин
male(peter).
male(john).
male(tom).
male(bob).

% Предикаты для женщин
female(mary).
female(jane).
female(ann).
female(lisa).
female(kate).

% Предикат для супругов
spouse(peter, jane).
spouse(jane, peter).
spouse(mary, bob).
spouse(bob, mary).
spouse(john, lisa).
spouse(lisa, john).

% Правила

% Определение ребенка (обратное к родительству)
child(X, Y) :- parent(Y, X).

% Определение отца
father(X, Y) :- parent(X, Y), male(X).

% Определение матери
mother(X, Y) :- parent(X, Y), female(X).

% Определение брата
brother(X, Y) :- parent(Z, X), parent(Z, Y), male(X), X \= Y.

% Определение сестры
sister(X, Y) :- parent(Z, X), parent(Z, Y), female(X), X \= Y.

% Определение дедушки
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% Определение бабушки
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% Определение бабушки/дедушки через супруга
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Определение потомка
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :- parent(Y, Z), descendant(X, Z).
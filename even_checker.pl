% Predicate to check if a number is even
is_even(N) :-
    0 is N mod 2.

% Example usage:
% ?- is_even(4).
% true.
%
% ?- is_even(5).
% false.
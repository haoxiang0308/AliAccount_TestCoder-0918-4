% Prolog predicate to check if a number is even
is_even(X) :-
    integer(X),
    X mod 2 =:= 0.

% Alternative implementation that also works with negative numbers
is_even_alt(X) :-
    integer(X),
    0 =:= X mod 2.
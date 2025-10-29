% Prolog predicate to check if a number is even
is_even(N) :-
    N mod 2 =:= 0.

% Alternative implementation using recursion for educational purposes
is_even_recursive(0).
is_even_recursive(N) :-
    N > 0,
    N1 is N - 2,
    is_even_recursive(N1).
is_even_recursive(N) :-
    N < 0,
    N1 is N + 2,
    is_even_recursive(N1).
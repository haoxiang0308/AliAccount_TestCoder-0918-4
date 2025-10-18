% Prolog predicate to check if a number is even
is_even(Number) :-
    integer(Number),
    Number mod 2 =:= 0.

% Alternative implementation using recursion (for positive numbers)
% is_even(0).
% is_even(Number) :-
%     Number > 0,
%     Number2 is Number - 2,
%     is_even(Number2).
% Auxiliary to round to two decimal places
roundTo(X, Y) :-
    Y is round(X * 100) / 100.
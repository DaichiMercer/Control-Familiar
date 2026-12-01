% progenitor(Progenitor, DescendienteDirecto).
progenitor(rosa, ana).
progenitor(luis, ana).
progenitor(rosa, diego).
progenitor(luis, diego).
progenitor(ana, sofia).
progenitor(mario, sofia).
progenitor(ana, pablo).
progenitor(mario, pablo).
progenitor(diego, lucia).
progenitor(elena, lucia).

hombre(luis).
hombre(diego).
hombre(mario).
hombre(pablo).
mujer(rosa).
mujer(ana).
mujer(elena).
mujer(sofia).
mujer(lucia).

hijo(H, P) :- progenitor(P, H), hombre(H).
hija(H, P) :- progenitor(P, H), mujer(H).

% setof agrupa por A y B: aunque compartan dos progenitores,
% cada pareja aparece una sola vez.
hermanos(A, B) :-
    setof(P, (progenitor(P, A), progenitor(P, B)), _),
    dif(A, B).

abuelo_o_abuela(A, N) :- progenitor(A, P), progenitor(P, N).

tio_o_tia(T, S) :- progenitor(P, S), hermanos(T, P).

% Primos hermanos: sus progenitores son hermanos entre sí.
primos(A, B) :-
    progenitor(P, A),
    progenitor(Q, B),
    hermanos(P, Q),
    dif(A, B).

ancestro(A, D) :- progenitor(A, D).
ancestro(A, D) :- progenitor(A, P), ancestro(P, D).

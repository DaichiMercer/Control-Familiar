:- begin_tests(familia).
:- ensure_loaded(familia).

test(hijo) :- hijo(pablo, ana).
test(hija) :- hija(sofia, mario).
test(filiacion_inversa, [fail]) :- hijo(diego, lucia).
test(hermanos_sin_repetir, all(H == [pablo])) :- hermanos(sofia, H).
test(misma_persona, [fail]) :- hermanos(ana, ana).
test(primos, set(P == [pablo, sofia])) :- primos(lucia, P).
test(hermanos_no_primos, [fail]) :- primos(sofia, pablo).
test(abuelos, set(A == [luis, rosa])) :- abuelo_o_abuela(A, lucia).
test(tios, set(T == [diego])) :- tio_o_tia(T, sofia).
test(ascendencia, set(A == [ana, luis, mario, rosa])) :- ancestro(A, pablo).

:- end_tests(familia).

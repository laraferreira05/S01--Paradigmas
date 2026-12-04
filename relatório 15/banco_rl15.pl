% Regra 1:
aliado(R1, R2) :- alianca(R1, R2).
aliado(R1, R2) :- alianca(R2, R1).

mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, ReinoBase),
    (ReinoBase == Reino ; aliado(ReinoBase, Reino)),
    \+ banido(Mercador).

% Query 1:
% ?- mercador_apto(Mercador, aurelia).


% Regra 2:
troca(C1, C2) :-
    (rota(C1, C2, _) ; rota(C2, C1, _)),
    reino(C1, R1),
    reino(C2, R2),
    R1 \== R2,
    produz(C1, Produto),
    \+ produz(C2, Produto).

% Query 2:
% ?- troca(rocha_negra, Cidade).


% Regra 3:
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),
    por_meio(Z, Destino, Meio).

% Query 3:
% ?- por_meio(solaris, Destino, estrada).


% Regra 4:
rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),
    \+ sitiada(Destino).
rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),
    \+ sitiada(Z),
    rota_segura(Z, Destino).

% Query 4:
% ?- rota_segura(solaris, Destino).
% ?- rota_segura(solaris, forte_cinza).

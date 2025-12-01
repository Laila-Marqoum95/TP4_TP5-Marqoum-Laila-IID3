:- dynamic reponse/2.

% ----------------------------- %
%   Partie interactive TP5      %
% ----------------------------- %

% Questions oui/non
demander(S) :-
    format("Avez-vous ~w ? (o/n) : ", [S]),
    read(Rep),
    asserta(reponse(S, Rep)).

% Vérifier un symptôme (avec mémorisation)
a_symptome(S) :-
    reponse(S, o), !.

a_symptome(S) :-
    reponse(S, n), !, fail.

a_symptome(S) :-
    demander(S),
    a_symptome(S).

% Maladies
maladie_interactive(grippe) :-
    a_symptome(fievre),
    a_symptome(courbatures),
    a_symptome(fatigue).

maladie_interactive(angine) :-
    a_symptome(mal_gorge),
    a_symptome(fievre).

maladie_interactive(covid) :-
    a_symptome(fievre),
    a_symptome(toux),
    a_symptome(fatigue).

maladie_interactive(allergie) :-
    a_symptome(eternuements),
    a_symptome(nez_qui_coule),
    \+ a_symptome(fievre).

% Liste symptômes explicatifs
symptomes_maladie(grippe,
    [fievre, courbatures, fatigue, toux]).

symptomes_maladie(angine,
    [mal_gorge, fievre]).

symptomes_maladie(covid,
    [fievre, toux, fatigue]).

symptomes_maladie(allergie,
    [eternuements, nez_qui_coule]).

% Trouver maladies
trouver_maladies(Liste) :-
    findall(M, maladie_interactive(M), Liste).

% Affichage résultats
afficher_resultats([]) :-
    write("Aucune maladie correspondante."), nl.

afficher_resultats(L) :-
    write("Vous pourriez avoir :"), nl,
    forall(member(M, L),
           (write("- "), write(M), nl)).

% Explications
expliquer([]).
expliquer([M|R]) :-
    write("Explication pour "), write(M), write(" : "), nl,
    symptomes_maladie(M, LL),
    write("Symptômes confirmés : "),
    forall((member(S, LL), reponse(S, o)),
           (write(S), write(", "))),
    nl, nl,
    expliquer(R).

% Programme principal
expert :-
    retractall(reponse(_, _)),
    trouver_maladies(L),
    afficher_resultats(L),
    expliquer(L).

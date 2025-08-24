% --- Faits ---
crime_type(assassinat).
crime_type(vol).
crime_type(escroquerie).

suspect(john).
suspect(mary).
suspect(alice).
suspect(bruno).
suspect(sophie).

% Motifs
has_motive(john, vol).
has_motive(mary, assassinat).
has_motive(alice, escroquerie).

% Présence sur la scène
was_near_crime_scene(john, vol).
was_near_crime_scene(mary, assassinat).

% Empreintes
has_fingerprint_on_weapon(john, vol).
has_fingerprint_on_weapon(mary, assassinat).

% Transactions bancaires
has_bank_transaction(alice, escroquerie).
has_bank_transaction(bruno, escroquerie).

% Identité factice
owns_fake_identity(sophie, escroquerie).

% --- Règles ---
% Vol
is_guilty(Suspect, vol) :- 
    has_motive(Suspect, vol),
    was_near_crime_scene(Suspect, vol),
    has_fingerprint_on_weapon(Suspect, vol).

% Assassinat
is_guilty(Suspect, assassinat) :-
    has_motive(Suspect, assassinat), 
    was_near_crime_scene(Suspect, assassinat), 
    has_fingerprint_on_weapon(Suspect, assassinat).

% Escroquerie
is_guilty(Suspect, escroquerie) :-
    has_motive(Suspect, escroquerie);
    has_bank_transaction(Suspect, escroquerie);
    owns_fake_identity(Suspect, escroquerie).

% --- Programme principal ---
main :- 
    current_input(Input),
    read(Input, crime(Suspect, CrimeType)),
    ( is_guilty(Suspect, CrimeType) ->
        writeln(guilty)
    ;
        writeln(not_guilty)
    ),
    halt.

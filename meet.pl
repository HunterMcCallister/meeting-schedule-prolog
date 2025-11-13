#!/opt/homebrew/bin/gprolog --consult-file

:- include('data.pl').
:- include('uniq.pl').

% Convert time(H, M, am/pm) to minutes since midnight
time_to_minutes(time(H, M, am), Minutes) :-
    ( H =:= 12 -> H24 is 0 ; H24 is H ),
    Minutes is H24 * 60 + M.

time_to_minutes(time(H, M, pm), Minutes) :-
    ( H =:= 12 -> H24 is 12 ; H24 is H + 12 ),
    Minutes is H24 * 60 + M.

% Less-than-or-equal for times
lte(T1, T2) :-
    time_to_minutes(T1, M1),
    time_to_minutes(T2, M2),
    M1 =< M2.

% Strict less-than for times
lt(T1, T2) :-
    time_to_minutes(T1, M1),
    time_to_minutes(T2, M2),
    M1 < M2.
% min and max of two times
min_time(T1, T2, TMin) :-
    ( lte(T1, T2) -> TMin = T1 ; TMin = T2 ).

max_time(T1, T2, TMax) :-
    ( lte(T1, T2) -> TMax = T2 ; TMax = T1 ).

% overlap(Slot1, Slot2, OverlapSlot):
% OverlapSlot is the intersection of Slot1 and Slot2, if non-empty
overlap(slot(S1, E1), slot(S2, E2), slot(SO, EO)) :-
    max_time(S1, S2, SO),
    min_time(E1, E2, EO),
    lt(SO, EO).  

non_zero_slot(slot(S, E)) :-
    lt(S, E).

% meet(Slot) is true when Slot is a time interval where all people are free
meet(Slot) :-
    people([First | Rest]),
    free(First, FirstSlot),
    common_free(Rest, FirstSlot, Slot),
    non_zero_slot(Slot).

% common_free(RestPeople, CurrentSlot, FinalSlot):
% intersect CurrentSlot with each person's free slot in turn
common_free([], Slot, Slot).
common_free([P | Ps], SlotIn, SlotOut) :-
    free(P, PSlot),
    overlap(SlotIn, PSlot, SlotMid),
    common_free(Ps, SlotMid, SlotOut).

people([ann,bob,carla]).

main :- findall(Slot, meet(Slot), Slots),
        uniq(Slots, Uniq),
        write(Uniq), nl, halt.

:- initialization(main).

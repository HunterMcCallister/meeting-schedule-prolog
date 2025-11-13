#!/opt/homebrew/bin/gprolog --consult-file


:- include('data.pl').

% Convert time (H, M, am) structure to total minutes since midnight
time_to_minutes(time(H, M, am), Minutes) :-
	(H =:= 12 -> H24 is 0 ; H24 is H),
	Minutes is H24 * 60 + M.

time_to_minutes(time(H, M, pm), Minutes) :-
	(H =:= 12 -> H24 is 12 ; H24 is H + 12),
	Minutes is H24 * 60 + M.

% Less-than_or-equal comparison for time structures
lte(T1, T2) :-
	time_to_minutes(T1, M1),
	time_to_minutes(T2, M2),
	M1 =< M2.

% Strict less-than comparison for time structures
lt(T1, T2) :-
	time_to_minutes(T1, M1),
	time_to_minutes(T2, M2),
	M1 < M2.

% meetone(Person, Slot) is true if Person is free for the entire Slot
meetone(Person, slot(StartReq, EndReq)) :-
	free(Person, slot(StartFree, EndFree)),
	lte(StartFree, StartReq),
	lte(EndReq, EndFree),
	lt(StartReq, EndReq).

main :- findall(Person,
		meetone(Person,slot(time(8,30,am),time(8,45,am))),
		People),
	write(People), nl, halt.

:- initialization(main).

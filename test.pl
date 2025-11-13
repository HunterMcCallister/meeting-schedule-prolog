#!/opt/homebrew/bin/gprolog --consult-file

:- include('data.pl').
:- include('meetone.pl').
:- include('meet.pl').


% % This program shows how to "unit test" a predicate, named foo.
% % The first foo fact prevents an "existence_error".
% % The second foo fact models the predicate under test,
% % which might evaluate to true or false, 

% foo :- false.
% %foo :- true.

% main :- (foo,
% 	 write('foo is true');
% 	 write('foo is not true')),
% 	nl, halt.


% Test lte/2
test_lte :-
    lte(time(8,30,am), time(9,00,am)) ->
        write('lte test passed'), nl ;
        write('lte test FAILED'), nl.

% Test overlap/3 for a known overlap
test_overlap :-
    overlap(slot(time(8,0,am), time(9,0,am)),
            slot(time(8,30,am), time(10,0,am)),
            slot(time(8,30,am), time(9,0,am))) ->
        write('overlap test passed'), nl ;
        write('overlap test FAILED'), nl.

% Test meetone/2 for a known case
test_meetone :-
    meetone(ann, slot(time(8,30,am), time(8,45,am))) ->
        write('meetone test passed'), nl ;
        write('meetone test FAILED'), nl.

main :- 
	test_lte,
	test_overlap,
	test_meetone,
	halt.

:- initialization(main).

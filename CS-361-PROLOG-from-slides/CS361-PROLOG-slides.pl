%PROLOG
likes(mary, john).
likes(tim, tom).
likes(mary, sue).

f(0, 1).
f(X,5) :- X =\= 0.

g(X, Y) :- Y is 2*X.

b(X, Y, Z) :- Z is 3*X*Y+1.

%Language
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
    speaks(Person1, L),
    speaks(Person2, L),
    Person1 \= Person2.

%Recursive Definitions
factorial(0,1).
factorial(N, Result) :-
    N > 0,
    M is N-1,
    factorial(M, SubResult),
    Result is N*SubResult.

fib(0,1).
fib(1,1).
fib(N, R) :-
    N > 1,
    N1 is N-1,
    N2 is N-2,
    fib(N1, R1),
    fib(N2, R2),
    R is R1+R2.

%Tracing
%trace, factorial(2,X).
%notrace, factorial(4,X).

%Built-in list ops
% append([1,2], [3,4], X).
% length([1,2,3], X).
% reverse([1,2,3], X).
% member(2, [1,2,3]).
% sort([3,1,2,3], X).

%Recursive Member
member1(X, [X|_]).
member1(X, [_|Y]) :- member1(X, Y).

%Recursive Append
append1([], X, X).
append1([H|T], Y, [H|Z]) :- append(T,Y,Z).

%Cut Operator
fcut(0,1) :- !.
fcut(_,5).

%Bubble Sort
bsort(L,S) :- 
    append(U, [A,B|V], L),
    B < A,
    !,
    append(U, [B,A|V], M),
    bsort(M,S).
bsort(L, L).

%TESTING

%Facts and queries

test(likes_direct_fact) :-
    likes(mary, john).

test(likes_all_solutions_backtracking) :-
    findall(X, likes(mary, X), Liked),
    Liked == [john, sue].

test(likes_closed_world_false) :-
    \+ likes(mary, tom).

test(likes_reverse_lookup) :-
    findall(Who, likes(Who, tom), Fans),
    Fans == [tim].

%Explicit definitions

test(f_zero_case) :-
    findall(Y, f(0, Y), Ys),
    Ys == [1].

test(f_positive_case) :-
    findall(Y, f(3, Y), Ys),
    Ys == [5].

test(f_negative_case) :-
    findall(Y, f(-2, Y), Ys),
    Ys == [5].

test(f_wrong_result) :-
    \+ f(0, 5).

test(g_forward_evaluation) :-
    g(4, Y),
    Y =:= 8.

test(g_negative_case) :-
    g(-3, Y),
    Y =:= -6.

test(g_zero_case) :-
    g(0, Y),
    Y =:= 0.

test(g_uninstantiated_rhs) :-
    catch((g(_, 8), Caught = false),
          error(instantiation_error, _), Caught = true),
    Caught == true.

test(b_positive_case) :-
    b(2, 3, Z),
    Z =:= 19.

test(b_zero_case) :-
    b(0, 5, Z),
    Z =:= 1.

test(b_negative_case) :-
    b(-2, 3, Z),
    Z =:= -17.

%Language relationships

test(speaks_mary_languages) :-
    findall(L, speaks(mary, L), Languages),
    Languages == [russian, english].

test(talkswith_no_common_language) :-
    \+ talkswith(bob, allen).

test(talkswith_excludes_self) :-
    \+ talkswith(mary, mary).

test(talkswith_variable_query_excludes_self) :-
    findall(Who, talkswith(Who, allen), Partners),
    Partners == [mary].

test(talkswith_mary_partners) :-
    findall(Who, talkswith(mary, Who), Partners),
    Partners == [allen, bob].

%Recursive definitions

test(factorial_base_case) :-
    findall(X, factorial(0, X), Xs),
    Xs == [1].

test(factorial_slide_trace_case) :-
    findall(X, factorial(4, X), Xs),
    Xs == [24].

test(factorial_ten) :-
    findall(X, factorial(10, X), Xs),
    Xs == [3628800].

test(factorial_negative_fails) :-
    \+ factorial(-1, _).

test(fib_base_cases) :-
    findall(R, fib(0, R), R0),
    findall(R, fib(1, R), R1),
    R0 == [1],
    R1 == [1].

test(fib_sequence_values) :-
    findall(R, (between(0, 6, N), fib(N, R)), Seq),
    Seq == [1, 1, 2, 3, 5, 8, 13].

test(fib_negative_fails) :-
    \+ fib(-1, _).

%Built-in list operations

test(builtin_append) :-
    append([1,2], [3,4], X),
    X == [1,2,3,4].

test(builtin_length) :-
    length([1,2,3], X),
    X == 3.

test(builtin_reverse) :-
    reverse([1,2,3], X),
    X == [3,2,1].

test(builtin_member) :-
    once(member(2, [1,2,3])).

test(builtin_sort) :-
    sort([3,1,2,3], X),
    X == [1,2,3].

%Recursive member

test(member_found) :-
    once(member1(b, [a,b,c])).

test(member_not_found) :-
    \+ member1(z, [a,b,c]).

test(member_empty_list) :-
    \+ member1(_, []).

test(member_generates_all_elements) :-
    findall(X, member1(X, [1,2,3]), Xs),
    Xs == [1,2,3].

%Append

test(append1_slide_example) :-
    findall(L, append1([english,russian], [spanish], L), Ls),
    Ls == [[english,russian,spanish]].

test(append1_empty_left) :-
    findall(L, append1([], [a,b], L), Ls),
    Ls == [[a,b]].

test(append1_empty_right) :-
    findall(L, append1([a,b], [], L), Ls),
    Ls == [[a,b]].

test(append1_split_mode_backtracking) :-
    findall(L1-L2, append1(L1, L2, [1,2]), Splits),
    Splits == [[]-[1,2], [1]-[2], [1,2]-[]].

%Cut operator

test(fcut_determinism) :-
    findall(Y, fcut(0, Y), Ys),
    Ys == [1].

test(fcut_fallback) :-
    fcut(10, Y),
    Y == 5.

test(fcut_negative_case) :-
    fcut(-3, Y),
    Y == 5.

test(fcut_bound_result) :-
    fcut(0, 5).

%Bubble sort

test(bsort_slide_example_deterministic) :-
    findall(Ans, bsort([5,2,3,1], Ans), Solutions),
    Solutions == [[1,2,3,5]].

test(bsort_empty_list) :-
    bsort([], Ans),
    Ans == [].

test(bsort_single_element) :-
    bsort([42], Ans),
    Ans == [42].

test(bsort_already_sorted) :-
    bsort([1,2,3,4], Ans),
    Ans == [1,2,3,4].

test(bsort_with_duplicates) :-
    bsort([3,1,3,2,1], Ans),
    Ans == [1,1,2,3,3].

test(bsort_negative_numbers) :-
    bsort([-3,2,-1,0], Ans),
    Ans == [-3,-1,0,2].
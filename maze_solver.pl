find_exit(Maze, Actions) :-
    valid_maze(Maze),
    Actions = [].

valid_maze(Maze) :-
    flatten_maze(Maze, Cells),
    count_cells(Cells, s, StartCount),
    StartCount =:= 1,
    count_cells(Cells, e, ExitCount),
    ExitCount >= 1,
    all_valid(Cells).

count_cells([], _, 0).
count_cells([X|T], X, N) :-
    count_cells(T, X, N1),
    N is N1 + 1.
count_cells([Y|T], X, N) :-
    Y \= X,
    count_cells(T, X, N).

% nextt: add all_valid and valid_cell predicates
% next: add flatten_maze predicate
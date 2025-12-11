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

all_valid([]).
all_valid([Cell|Rest]) :-
    valid_cell(Cell),
    all_valid(Rest).

valid_cell(f).
valid_cell(w).
valid_cell(s).
valid_cell(e).

flatten_maze([], []).
flatten_maze([Row|Rows], Flat) :-
    flatten_maze(Rows, Rest),
    append(Row, Rest, Flat).
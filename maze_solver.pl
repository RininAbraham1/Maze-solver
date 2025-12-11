find_exit(Maze, Actions) :-
    valid_maze(Maze),
    find_start(Maze, StartRow, StartCol),
    solve_maze(Maze, StartRow, StartCol, [], Actions).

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

find_start(Maze, Row, Col) :-
    find_start_row(Maze, 0, Row, Col).

find_start_row([Row|_], CurrentRow, CurrentRow, Col) :-
    find_start_col(Row, 0, Col).
find_start_row([_|Rows], CurrentRow, Row, Col) :-
    NextRow is CurrentRow + 1,
    find_start_row(Rows, NextRow, Row, Col).

find_start_col([s|_], CurrentCol, CurrentCol).
find_start_col([_|Cells], CurrentCol, Col) :-
    NextCol is CurrentCol + 1,
    find_start_col(Cells, NextCol, Col).

cell_at(Maze, Row, Col, Value) :-
    nth0(Row, Maze, RowList),
    nth0(Col, RowList, Value).

move_left(Row, Col, Row, NewCol) :- NewCol is Col - 1.
move_right(Row, Col, Row, NewCol) :- NewCol is Col + 1.
move_up(Row, Col, NewRow, Col) :- NewRow is Row - 1.
move_down(Row, Col, NewRow, Col) :- NewRow is Row + 1.

valid_position(Maze, Row, Col) :-
    Row >= 0,
    Col >= 0,
    length(Maze, Rows),
    Row < Rows,
    nth0(0, Maze, FirstRow),
    length(FirstRow, Cols),
    Col < Cols,
    cell_at(Maze, Row, Col, Value),
    Value \= w.

solve_maze(Maze, Row, Col, Visited, Actions) :-
    cell_at(Maze, Row, Col, Cell),
    (Cell = e -> 
        Actions = []
    ;
        member(Direction, [left, right, up, down]),
        (Direction = left -> move_left(Row, Col, NewRow, NewCol)
        ; Direction = right -> move_right(Row, Col, NewRow, NewCol)
        ; Direction = up -> move_up(Row, Col, NewRow, NewCol)
        ; Direction = down -> move_down(Row, Col, NewRow, NewCol)
        ),
        valid_position(Maze, NewRow, NewCol),
        \+ member(pos(NewRow, NewCol), Visited),
        solve_maze(Maze, NewRow, NewCol, [pos(Row, Col)|Visited], RestActions),
        Actions = [Direction|RestActions]
    ).
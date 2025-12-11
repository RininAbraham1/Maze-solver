\# Project 2: Maze Solver in Prolog



\## Files

\- `maze\_solver.pl` - Main solution with `find\_exit/2` predicate

\- `example.pl` - Test mazes and `display\_map/1` visualizer

\- `test.pl` - Random maze generator (`gen\_map/4`)

\- `devlog.md` - Development log with work sessions



\## How to Run

1\. Start SWI-Prolog: `swipl`

2\. Load files: `\[example, maze\_solver].`

3\. Test: `simple\_map(M), find\_exit(M, A).`

4\. Random mazes: `\[test, maze\_solver].`, then `gen\_map(4, 10, 10, M), find\_exit(M, A).`



\## Implementation

\- Validates mazes: exactly one start, at least one exit, all valid cells

\- Depth-first search with backtracking

\- Tracks visited positions to avoid loops

\- Returns list of actions: left, right, up, down

\- Works with both bound and unbound action lists


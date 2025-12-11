December 12, 2025 - 8:23 pm


Starting Project 2 tonight. It's a maze solver in Prolog. Have to write a predicate find exit which is a predicate which takes a maze and returns moves to break out.



These grid items consisting of lists of lists are the mazes. There are several symbols: f empty floor spaces, w walls that cannot be passed, s starting point, and e exits. There can be more than one exit and that is good.



I must ensure that the maze is a valid one - there must be one start point, and no less than one exit. And the predicate must serve in giving it the moves or in stating whether it may find them.


December 12, 2025 - 8:35 pm

Okay, looking at the example.pl file now. It has some test mazes to work with. There's simple\_map which is just start, floor, exit in a straight line. Then basic\_map and basic\_map2 that are bigger with walls and turns.



There's also a bunch of bad\_map examples that should fail, ones with wrong start counts or no exits. Those will be good for testing my validation.



The file has a display\_map predicate too that makes ASCII art of the maze. That'll be super helpful for debugging when I can actually see what the maze looks like.

Now checking test.pl. This has a random maze generator called gen\_map. It looks pretty complex, uses recursive division algorithm to build mazes. There's also show\_random\_map that displays generated mazes.



This will be really useful once I have a basic solver working, I can test it on random mazes to make sure it handles different cases.

December 12, 2025 - 8:41 pm



It is time to start considering how to approach this. In Prolog I would use map and filter but in functional this is not the case. I will have to ponder composition - construct larger predicates out of smaller ones.



As well as, validation must be a combination of checking: number of starts, number of exits, every cell is valid. Both those might be independent predicates that I use together.



Also, there is the concept of functional core vs imperative shell. The essence would be raw facts regarding the maze what cell where, what is good. The shell would be the searching component that attempts the alternative paths.



I ought to construct small re-usable predicates. Something such as cellat/4 to find out a cell value, validmove/3 to see whether you can move somewhere. then construct the solving logic on top o.

Decemeber 12, 2025 - 8:49 pm

Saw the basic\_map visualization. It's a 3x3 grid: walls on the sides, start in top middle, exit bottom left. Path should be down, left, down. Good to have this visual for testing.



Starting to code now. First task: write validation predicates. Need to check if maze has exactly one 's', at least one 'e', and all cells are valid symbols (f, w, s, or e).

December 12, 2025 - 8:50 pm 

Working on validation. function predicate working - the number of times a symbol appears in the list. It is similar to a generic pattern of counting that I can reuse. It works with simplemap - true with sound mazes. And still have to add allvalid to ensure that every cell is f, w, s or e. The compositional style is effective: the combination of countcells checks and cell validation.

December 12 , 2025 - 9:10 pm

Session 1 complete. Validation working. simple\_map returns true, bad\_map returns false. The compositional design worked: count\_cells checks symbol counts, all\_valid checks each cell with valid\_cell, flatten\_maze handles 2D structure. Each predicate does one thing. The count\_cells pattern is reusabe.

Taking a short break and then continuing onto session 2.

Decemeber 12, 2025 - 9:50 pm

Session 2 complete . Fixed find\_start variable issues. Now finds start positions correctly: simple\_map at (0,0), basic\_map at (0,1). Movement predicates, cell access, and position checking all working. 


December 12, 2025 - 9:55 pm 

Starting final session. Need to implement solve\_maze with backtracking. Will use depth-first search: try each direction, check valid move, track visited positions to avoid loops, build action list recursively. Base case: when cell is 'e', return empty action list. Using the building blocks from session 2: move predicates, valid\_position, cell\_at.

Decemeber 12, 2025 - 10:20 pm

Session 3 complete. Implemented solve\_maze with backtracking. Uses depth first search: tries directions, checks valid moves with valid\_position, tracks visited positions to avoid loops. Base case when cell is 'e'. Tested successfully: simple\_map returns , basic\_map returns matching sample output.






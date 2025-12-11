December 12, 2025 - 8:23 PM


Starting Project 2 tonight. It's a maze solver in Prolog. Have to write a predicate find exit which is a predicate which takes a maze and returns moves to break out.



These grid items consisting of lists of lists are the mazes. There are several symbols: f empty floor spaces, w walls that cannot be passed, s starting point, and e exits. There can be more than one exit and that is good.



I must ensure that the maze is a valid one - there must be one start point, and no less than one exit. And the predicate must serve in giving it the moves or in stating whether it may find them.


December 12, 2025 - 8:35 pm

Okay, looking at the example.pl file now. It has some test mazes to work with. There's simple\_map which is just start, floor, exit in a straight line. Then basic\_map and basic\_map2 that are bigger with walls and turns.



There's also a bunch of bad\_map examples that should fail, ones with wrong start counts or no exits. Those will be good for testing my validation.



The file has a display\_map predicate too that makes ASCII art of the maze. That'll be super helpful for debugging when I can actually see what the maze looks like.

Now checking test.pl. This has a random maze generator called gen\_map. It looks pretty complex, uses recursive division algorithm to build mazes. There's also show\_random\_map that displays generated mazes.



This will be really useful once I have a basic solver working, I can test it on random mazes to make sure it handles different cases.




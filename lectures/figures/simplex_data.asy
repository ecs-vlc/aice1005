// written by simplexData.py -- do not edit
pair[] spath = {(0.0, 0.0), (0.0, 10.0), (8.0, 6.0)};
int sFrames = 8;
string[][] sLines = {{"f = 0 + 30x_1 + 50x_2", "x_3 = 40 - 2x_1 - 4x_2", "x_4 = 36 - 3x_1 - 2x_2"}, {"f = 0 + 30x_1 + {\color{blue}50x_2}", "x_3 = 40 - 2x_1 - {\color{blue}4x_2}", "x_4 = 36 - 3x_1 - {\color{blue}2x_2}"}, {"f = 0 + 30x_1 + {\color{blue}50x_2}", "{\color{red}x_3} = 40 - 2x_1 - {\color{blue}4x_2}", "x_4 = 36 - 3x_1 - {\color{blue}2x_2}"}, {"f = 500 + 5x_1 - \tfrac{25}{2}x_3", "x_2 = 10 - \tfrac{1}{2}x_1 - \tfrac{1}{4}x_3", "x_4 = 16 - 2x_1 + \tfrac{1}{2}x_3"}, {"f = 500 + {\color{blue}5x_1} - \tfrac{25}{2}x_3", "x_2 = 10 - {\color{blue}\tfrac{1}{2}x_1} - \tfrac{1}{4}x_3", "x_4 = 16 - {\color{blue}2x_1} + \tfrac{1}{2}x_3"}, {"f = 500 + {\color{blue}5x_1} - \tfrac{25}{2}x_3", "x_2 = 10 - {\color{blue}\tfrac{1}{2}x_1} - \tfrac{1}{4}x_3", "{\color{red}x_4} = 16 - {\color{blue}2x_1} + \tfrac{1}{2}x_3"}, {"f = 540 - \tfrac{45}{4}x_3 - \tfrac{5}{2}x_4", "x_1 = 8 + \tfrac{1}{4}x_3 - \tfrac{1}{2}x_4", "x_2 = 6 - \tfrac{3}{8}x_3 + \tfrac{1}{4}x_4"}, {"f = 540 - \tfrac{45}{4}x_3 - \tfrac{5}{2}x_4", "x_1 = 8 + \tfrac{1}{4}x_3 - \tfrac{1}{2}x_4", "x_2 = 6 - \tfrac{3}{8}x_3 + \tfrac{1}{4}x_4"}};
string[][] sNotes = {{"$x_1, x_2 = 0$:\ vertex $(0, 0)$, $f = 0$"}, {"$f$ rises by $50$ for each unit of $x_2$:", "increase $x_2$ from 0"}, {"$x_3 \geq 0$ while $x_2 \leq 10$", "$x_4 \geq 0$ while $x_2 \leq 18$", "{\color{red}$x_3$ reaches 0 first}: it leaves"}, {"$x_1, x_3 = 0$:\ vertex $(0, 10)$, $f = 500$"}, {"$f$ rises by $5$ for each unit of $x_1$:", "increase $x_1$ from 0"}, {"$x_2 \geq 0$ while $x_1 \leq 20$", "$x_4 \geq 0$ while $x_1 \leq 8$", "{\color{red}$x_4$ reaches 0 first}: it leaves"}, {"$x_3, x_4 = 0$:\ vertex $(8, 6)$, $f = 540$"}, {"no positive coefficient in $f$:", "increasing any $x_j$ from 0 lowers $f$,", "so $f = 540$ is optimal"}};
pair[] sAt = {(0.0, 0.0), (0.0, 0.0), (0.0, 0.0), (0.0, 10.0), (0.0, 10.0), (0.0, 10.0), (8.0, 6.0), (8.0, 6.0)};
int[] sEnter = {0, 2, 2, 0, 1, 1, 0, 0};
int[] sStep = {0, 0, 0, 1, 1, 1, 2, 2};
int mfValue = 8;
string[] mfFrom = {"S", "S", "A", "A", "B", "B", "C", "D"};
string[] mfTo = {"A", "B", "D", "C", "C", "T", "T", "T"};
int[] mfCap = {6, 3, 4, 3, 2, 4, 2, 3};
int[] mfFlow = {5, 3, 3, 2, 0, 3, 2, 3};
bool[] mfCut = {false, true, false, false, false, false, true, true};

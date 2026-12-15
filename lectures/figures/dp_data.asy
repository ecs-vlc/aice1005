// written by dpData.py -- do not edit
string[] greedyLines = {"It is a truth universally", "acknowledged, that a single", "man in possession of a good", "fortune, must be in want of", "a wife. However little", "known the feelings or views", "of such a man may be on his", "first entering a", "neighbourhood,"};
int[] greedyGaps = {2, 0, 0, 0, 5, 0, 0, 11, -1};
string[] dpLines = {"It is a truth universally", "acknowledged, that a single", "man in possession of a", "good fortune, must be in", "want of a wife. However", "little known the feelings", "or views of such a man may", "be on his first entering a", "neighbourhood,"};
int[] dpGaps = {2, 0, 5, 3, 4, 2, 1, 1, -1};
int lineWidth = 27;
pair[] city = {(1.943, 0.603), (3.906, 0.290), (3.215, 1.463), (0.348, 2.030), (0.225, 1.735), (0.419, 0.363), (2.547, 3.307)};
int[][] hkPath = {{0, 5, 4, 3, 2, 1}, {0, 5, 4, 3, 1, 2}, {0, 1, 2, 5, 4, 3}, {0, 1, 2, 5, 3, 4}, {0, 1, 2, 3, 4, 5}};
real[] hkLen = {7.53, 8.57, 8.06, 8.34, 7.98};
real[] hkStep = {3.31, 1.96, 2.54, 2.80, 3.63};
int hkBest = 1;

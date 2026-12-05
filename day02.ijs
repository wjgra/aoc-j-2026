input =. 'roygbv' i. }: 1!:1 <'input02.txt'

NB. If you are at position n, and need to get to the next i mod 6, you need to add (i-n) mod 6, mapping 0 to 6
]part1 =. 0 ( ] F.. {{>:y+6|(<:x-y)}}) input

NB. Amusingly, if your input has all six colours in then you can calculate the maximum distance exactly.
NB. 6 * num(r) + 5 + 6 * (num(v)-1) + 5 + 6 * (num(b)-1) + ... + 5 + 6 * (num(o)-1) = 6 * len(input) - 5
]part2 =. 5-~6*#input

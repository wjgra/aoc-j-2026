input =. <;._2 (1!:1 <'input04.txt')  

NB. Returns true if a stamp of length x can reproduce y 
stamp =. {{*./*./@({.&=)@ ('? '-.~])"1 |:(-x)]\y}}
len =. {{(>:^:(-.@(stamp&y))^:_) 1}}

]part1 =. +/len"1 >input

]part2 =. len;input

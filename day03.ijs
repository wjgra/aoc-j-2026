#!/usr/local/bin/jconsole

input =: '.#'&i. ;._2 (1!:1 <'input03.txt')

NB. Find unordered pairs which lie on diagonals of squares, then check
NB. whether the remaining points are in the grid.
pairs =. {{ (,</~ i. #y) # (,/@:(,"1/~)) y }} 4$.$.input
diag =. ((=/@:-/"_1) _2]\"_1 pairs) # pairs

echo part1 =. +/{{
  'r1 c1 r2 c2' =. y
  *./((r1,c2);(r2,c1)) { input
}}"1 diag

valid =: {{
  'r c' =. y
  'rows cols' =. $x
  if. *./(0 <: r),(r < rows),(0 <: c),(c < cols) do. (<y) { x else. 0 end.
}}

NB. For simplicity, count non-orthogonal squares only and reuse part 1.
NB. These squares can be uniquely identified by the North-to-East edge.
echo part2 =. part1 + +/{{
  'r1 c1 r2 c2' =. y
  'dr dc' =. edge =. (r2-r1),(c2-c1)
  assert. dr >: 0
  if. (dr = 0) +. (dc <: 0) do. 0 return. end.

  NB. Taking r1 c1 as N, r2 c2 as E, find remaining candidate vertices
  perp_edge =. dc, -dr
  west =. (r1, c1) + perp_edge
  south =. (r2, c2) + perp_edge
  assert. south = west + edge 
  if. (input valid west) *. (input valid south) do. 1 else. 0 end.
}}"1 pairs

exit 0

NB. Self-reflection: building the pairs array upfront is memory intensive - although this takes
NB. <1s to execute on my machine, we could probably do something nicer. For instance, for part 1
NB. we could iterate over every diagonal of the input array in our search for main diagonals of
NB. squares.
NB.
NB. In terms of pure style, this is the first puzzle that I've done as a script - this should
NB. really take the input file as an input, and part1/part2 should be verbs rather than nouns.
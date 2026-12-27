#!/usr/local/bin/jconsole

append =: {{
  assert. (x >: 0) *. (x <: 9)
  if. y = 0 do. x else. ".,":@>y;x end.
}}

test_append =: {{
  assert. 9 = 9 append 0
  assert. 1234 = 4 append 123
  assert. 100 = 0 append 10
  echo '[A] tests passed!'
}}

bksp =: {{ if. y = 0 do. 0 else. ".}:":y end. }}

test_bksp =: {{
  assert. 0 = bksp 0
  assert. 0 = bksp 9
  assert. 123 = bksp 1234
  echo '[bskp] tests passed!'
}}

replace =: {{
  assert. 2 = $x
  'from to' =. x
  assert. (from >: 0) *. (from <: 9)
  assert. (to >: 0) *. (to <: 9)
  ".(":"0 >x) rplc~ ":y
}}

test_replace =: {{
  assert. 808 = (1;8) replace 101
  assert. 8 = (1;8) replace 1
  assert. 8 = (0;8) replace 0
  echo '[A->B] tests passed!'
}}

oct =: (10 #. 8 #.inv])"0

test_oct =: {{
  assert. 173 = oct 123
  assert. 255 = oct 173
  echo '[oct] tests passed!'
}}

NB. Ideally we would use gerunds rather than parsing the op
NB. on every iteration, but this still runs very quickly.
apply_ops =: {{
  ~.; x {{
    op =. deb >x
    select. op
      case. 'bksp' do. bksp y return.
      case. 'oct' do. oct y return.
    end.

    if. 1=#op do. (".op) append y return. end.

    select. ({. op)
      case. '*' do. (".}. op) * y return.
      case. '/' do. y <.@% (".}. op) return.
    end.

    if. '->'=}.}: op do. ((".{.op);(".{:op)) replace y return. end.

    echo 'Failed to parse operation: ', op
    exit 1
  }} each "0 1/ y
}}

part1 =: {{
  +/ y apply_ops^:3 (,0) 
}}

part2 =: {{
  ops =: y
  +/> {: {{
    'front seen' =. y
    new =. ((10000&>#])(ops apply_ops front)) -. seen
    new;(seen,new)
  }}^:_ (;~,0)
}}

getenv =: {{ try. 2!:5 y catch. '' end. }}

main =: {{
  if. getenv 'TEST' do.
    echo 'Starting tests...'
    test_append ''
    test_bksp ''
    test_replace ''
    test_oct ''
    echo 'All tests passed!'
    exit 0
  end.

  if. 3 > #ARGV do.
    echo 'usage: ./day05.ijs <input-file>'
    exit 1
  end.

  input =. 1!:1 ( 2 { ARGV)
  buttons =: }:@}. each <;._2 (input-.LF),' '

  echo 'Part 1: ', ":part1 buttons
  echo 'Part 2: ', ":part2 buttons
  
  exit 0
}}

main ''

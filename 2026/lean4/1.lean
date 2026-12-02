import Std.Data.HashMap.Basic

def main : IO Unit := do
  let filename := "inputs/1.txt"
  let ids := ((← IO.FS.readFile filename).split Char.isWhitespace) 
             |>.filter (fun s => !s.isEmpty)
             |>.map String.Slice.toNat!
             |>.toList

  -- count # of occurances of each number
  let counter := ids.foldl (fun counter id => counter.alter id (fun old => some (1 + old.getD 0))) ({}: Std.HashMap Nat Nat)
  
  let order := counter.toList.mergeSort (fun a b => a.2 > b.2) 
  -- order wrt count
  let part1 := order.take 3 
              |>.map (fun (a, _) => a)
  IO.println s!"Part 1: {part1.prod}"

  let part2 := order.reverse
              |>.take 3
              |>.map (fun (a, _) => a)
  IO.println s!"Part 2: {part2.prod}"

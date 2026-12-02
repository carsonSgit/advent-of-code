ids = File.readlines(File.join(__dir__, "input.txt"), chomp: true)
counts = ids.tally

id = ids.tally
  .sort_by {|element, count| -count}
  .first(3)
  .map {|id, _| id.to_i}
  .reduce(:*)
p id

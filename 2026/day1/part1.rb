ids = File.readlines(File.join(__dir__, "input.txt"), chomp: true)
counts = ids.tally

top_count = ids.tally.sort_by {|element, count| -count}.first(3)
p top_count

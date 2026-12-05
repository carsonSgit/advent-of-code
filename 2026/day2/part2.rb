COLORS = "roygbv"

def rearrange(program)
  counts = program.chars.tally
  color = 0
  total = 0

  program.length.times do
    6.times do |steps_back|
      candidate = (color - steps_back) % 6
      letter = COLORS[candidate]
      next if counts.fetch(letter, 0).zero?

      total += 6 - steps_back
      counts[letter] -= 1
      color = candidate
      break
    end
  end

  total
end

puts rearrange(File.read(ARGV.fetch(0)).strip)

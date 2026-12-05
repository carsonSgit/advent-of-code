INDEX = "roygbv".chars.each_with_index.to_h

def travel(program)
  color = INDEX.fetch("r")
  program.each_char.sum do |step|
    target = INDEX.fetch(step)
    hop = (target - color) % 6
    hop = 6 if hop.zero?
    color = target
    hop
  end
end

puts travel(File.read(ARGV.fetch(0)).strip)

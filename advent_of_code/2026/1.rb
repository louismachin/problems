def part_one(input)
    input.uniq.map { |key| [key, input.count(key)] }
    .sort { |a, b| b[1] <=> a[1] }.first(3).map(&:first).inject(:*)
end

def part_two(input)
    input.uniq.map { |key| [key, input.count(key)] }
    .sort { |a, b| a[1] <=> b[1] }.first(3).map(&:first).inject(:*)
end

example = File.readlines('1_example.txt').map(&:chomp).map(&:to_i)
input   = File.readlines('1_input.txt').map(&:chomp).map(&:to_i)

puts part_one(example)
puts part_one(input)

puts part_two(example)
puts part_two(input)
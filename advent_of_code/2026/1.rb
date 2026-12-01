def part_one(input)
    hash = {}
    input.uniq.each { |key| hash[key] = input.count(key) }
    hash.to_a.sort { |a, b| b[1] <=> a[1] }.first(3).map(&:first).inject(:*)
end

def part_two(input)
    hash = {}
    input.uniq.each { |key| hash[key] = input.count(key) }
    hash.to_a.sort { |a, b| a[1] <=> b[1] }.first(3).map(&:first).inject(:*)
end

example = File.readlines('1_example.txt').map(&:chomp).map(&:to_i)
input   = File.readlines('1_input.txt').map(&:chomp).map(&:to_i)

puts part_one(example)
puts part_one(input)

puts part_two(example)
puts part_two(input)
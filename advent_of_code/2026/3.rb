def part_one(input)
    trees = []
    c = 0
    input.each_with_index { |r, j| r.each_with_index { |s, i| trees << [i, j] if s == '#' } }
    for x, y in trees do
        o = 1
        while (x + o < input.size) && (y + o < input.size)
            c += 1 if trees.include?([x + o, y]) && trees.include?([x + o, y + o]) && trees.include?([x, y + o])
            o += 1
        end
    end
    return c
end

def part_two(input)
end

example_a = File.readlines('3_example_a.txt').map(&:chomp).map(&:chars)
example_b = File.readlines('3_example_b.txt').map(&:chomp).map(&:chars)
example_c = File.readlines('3_example_c.txt').map(&:chomp).map(&:chars)
input = File.readlines('3_input.txt').map(&:chomp).map(&:chars)


puts part_one(example_a) # 1
puts part_one(example_b) # 5
puts part_one(example_c) # 30
puts part_one(input)

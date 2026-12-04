require 'set'

def part_one(trees)
    c = 0
    for x, y in trees do
        o = 1
        while (x + o < input.size) && (y + o < input.size)
            c += 1 if trees.include?([x + o, y]) && trees.include?([x + o, y + o]) && trees.include?([x, y + o])
            o += 1
        end
    end
    return c
end

def part_two(trees)
    c = 0
    trees.each do |x, y|
        trees.each do |x2, y2|
            dx, dy = x2 - x, y2 - y
            next unless dx > 0 && dy >= 0
            c += 1 if trees.include?([x + dx - dy, y + dy + dx]) && trees.include?([x - dy, y + dx])
        end
    end
    return c
end

def parse(input)
    trees = Set.new
    input.each_with_index { |r, j| r.each_with_index { |s, i| trees << [i, j] if s == '#' } }
    return trees
end

example_a = parse(File.readlines('3_example_a.txt').map(&:chomp).map(&:chars))
example_b = parse(File.readlines('3_example_b.txt').map(&:chomp).map(&:chars))
example_c = parse(File.readlines('3_example_c.txt').map(&:chomp).map(&:chars))
example_d = parse(File.readlines('3_example_d.txt').map(&:chomp).map(&:chars))
input = parse(File.readlines('3_input.txt').map(&:chomp).map(&:chars))


puts part_one(example_a) # 1
puts part_one(example_b) # 5
puts part_one(example_c) # 30
puts part_one(input)

puts part_two(example_d) # 196
puts part_two(input) # 196
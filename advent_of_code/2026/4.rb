def min_period(code)
    n = code.size
    (1..n).find do |p|
        (0...p).all? do |r|
            (r...n).step(p)
                .map { |i| code[i] }
                .reject { |c| c == '?' }
                .uniq.size <= 1
        end
    end
end

def part_one(input)
    input.sum { |code| min_period(code) }
end

def part_two(input)
    min_period(input.join)
end

example_a = File.readlines('4_example_a.txt').map(&:chomp)
example_b = File.readlines('4_example_b.txt').map(&:chomp)
input = File.readlines('4_input.txt').map(&:chomp)

puts part_one(example_a) # 16
puts part_one(input)

puts part_two(example_b) # 16
puts part_two(input)
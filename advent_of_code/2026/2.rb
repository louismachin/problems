def distance(from, to)
    d = ('roygbv'.index(to) - 'roygbv'.index(from)) % 'roygbv'.size
    d.zero? ? 6 : d
end

def part_one(input)
    sum, from = 0, 'r'
    for to in input do
        sum += distance(from, to)
        from = to
    end
    return sum
end

def part_two(input)
    part_one('rvbgyo'.chars.flat_map { |c| [c] * input.count(c) })
end

input = File.readlines('2_input.txt').map(&:chomp).first.chars


puts part_one('roygbv'.chars) # 11
puts part_one('vbgyor'.chars) # 30
puts part_one('vvvvvv'.chars) # 35
puts part_one(input)

puts part_two('vrvbvg'.chars) # 33
puts part_two('groovyyoyo'.chars) # 55
puts part_two('roygbvroygbvroygbv'.chars) # 103
puts part_two(input)
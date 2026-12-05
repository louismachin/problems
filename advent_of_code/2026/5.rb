require 'set'

def press(state, button)
  new_state =
    if ('0'..'9').include?(button) then state * 10 + button.to_i
    elsif button[0] == '*'         then state * button[1..].to_i
    elsif button[0] == '/'         then state / button[1..].to_i
    elsif button.include?('->')    then state.to_s.gsub(*button.split('->')).to_i
    elsif button == 'oct'          then state.to_s(8).to_i
    elsif button == 'bksp'         then state / 10
    else raise "Unknown button [#{button}]"
    end
  new_state > 9999 ? state : new_state
end

def solve(buttons) = buttons.reduce(0) { |state, b| press(state, b) }

def part_one(input)
    input.repeated_permutation(3).to_a.map { |b| solve(b) }.uniq.sum
end

def part_two(buttons)
    # BFS
    seen, queue = Set[0], [0]
    until queue.empty?
        state = queue.shift
        buttons.each do |b|
            n = press(state, b)
            queue << n if seen.add?(n)
        end
    end
    seen.sum
end

example = File.read('5_example.txt').chomp.split(' ').map { |s| s[1..-2] }
input = File.read('5_input.txt').chomp.split(' ').map { |s| s[1..-2] }

puts part_one(example)
puts part_one(input)

puts part_two(example)
puts part_two(input)
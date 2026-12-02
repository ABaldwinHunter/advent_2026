path = 'input.txt'
# path = 'sample.txt'
instructions = File.read(path).chomp.split("") # new line at end

NUMERIC_MAPPING = {
  "r" => 0,
  "o" => 1,
  "y" => 2,
  "g" => 3,
  "b" => 4,
  "v" => 5,
}

# steps
#
# walk through and grab the numeric representation and infer the distance to next step
#

current_position = 0 # "r"
total_distance = 0

instructions.each do |instruction|
  next_number = NUMERIC_MAPPING.fetch(instruction)

  distance = if next_number == current_position
               6
             elsif next_number > current_position
               (next_number - current_position)
             else
               (5 - current_position) + next_number + 1
             end

  puts "current_position #{current_position}"
  puts "next_number #{next_number}"
  puts "distance is #{distance}"
  puts "*"*80

  total_distance += distance
  current_position = next_number
end

puts "total distance #{total_distance}"

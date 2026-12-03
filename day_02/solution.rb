path = 'input.txt'
# path = 'sample.txt'
# path = 'sample_2.txt'
# path = 'sample_3.txt'
# path = 'sample_4.txt'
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

# part 1
# current_position = 0 # "r"
# total_distance = 0

# instructions.each do |instruction|
#   next_number = NUMERIC_MAPPING.fetch(instruction)

#   distance = if next_number == current_position
#                6
#              elsif next_number > current_position
#                (next_number - current_position)
#              else
#                (5 - current_position) + next_number + 1
#              end

#   puts "current_position #{current_position}"
#   puts "next_number #{next_number}"
#   puts "distance is #{distance}"
#   puts "*"*80

#   total_distance += distance
#   current_position = next_number
# end

# puts "total distance #{total_distance}"
##

def get_total_distance(instructions)
  current_position = 0 # "r"
  total_distance = 0

  instructions.each do |instruction|
    # puts "instruction #{instruction}"

    next_number = NUMERIC_MAPPING.fetch(instruction)

    distance = distance(next_number, current_position)

    # puts "current_position #{current_position}"
    # puts "next_number #{next_number}"
    # puts "distance is #{distance}"
    # puts "*"*80

    total_distance += distance
    current_position = next_number
  end

  puts "total distance #{total_distance}"
end

def distance(next_number, current_position)
  if next_number == current_position
    6
  elsif next_number > current_position
    (next_number - current_position)
  else
    (5 - current_position) + next_number + 1
  end
end

# first rearrange the instructions
#
#
sorted = []
# always start at r
#
# the farthest are: r,
# farthest is identical, followed by the ones just before you
#
last_letter = "r"
current_index = 0
total = instructions.length

indices_used = {}

while current_index < total do
  # identify the next best available letter and move it up

  last_num = NUMERIC_MAPPING.fetch(last_letter)

  # iterate over the options while trying to find next best

  best_instruction = nil
  best_instruction_index = nil
  best_instruction_distance = 0

  # pp instructions

  instructions.each.with_index do |instruction, i|
    # next if i <= current_index
    next if indices_used.fetch(i, false) # mark deleted items
    numeric_rep = NUMERIC_MAPPING.fetch(instruction)
    distance = distance(numeric_rep, last_num)

    if distance > best_instruction_distance
      best_instruction = instruction
      best_instruction_distance = distance
      best_instruction_index = i
    end
  end

  last_letter = best_instruction

  indices_used[best_instruction_index] = true

  sorted << best_instruction

  current_index += 1
end

# then get total distance
#
pp sorted

get_total_distance(sorted) # 5848 too high

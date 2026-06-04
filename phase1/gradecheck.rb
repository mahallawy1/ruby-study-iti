marks = []

puts "enter number of subjectsss:"
total_subjects = gets.to_i

while total_subjects <= 0
  puts "number must be greater than zero."
  total_subjects = gets.to_i
end

index = 1

while index <= total_subjects
  print "Enter mark #{index}: "
  current_mark = gets.to_i

  while current_mark < 0 || current_mark > 100
    puts "Mark must bee betwen 0 and 100."
    print "Enter mark #{index}: "
    current_mark = gets.to_i
  end

  marks << current_mark
  index += 1
end

average_score = marks.sum.to_f / marks.length

grade_result =
  if average_score >= 90
    "A"
  elsif average_score >= 80
    "B"
  elsif average_score >= 70
    "C"
  elsif average_score >= 60
    "D"
  else
    "F"
  end


puts "average score : #{average_score.round(2)}"
puts "letter grade  : #{grade_result}"
puts "highest mark  : #{marks.max}"
puts "lowest mark   : #{marks.min}"
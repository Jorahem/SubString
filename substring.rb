def substrings(word, dictionary)
  word = word.downcase
  result = Hash.new(0)

  dictionary.each do |sub|
    sub = sub.downcase
    count = word.scan(sub).length
    result[sub] += count if count > 0
  end

  result
end

# dictionary = ["below", "low", "be", "below", "el", "lo", "bow"]
# puts substrings("Below", dictionary)
dictionary = ["car", "ar", "ca", "a", "arc", "cat"]

puts substrings("Caramel", dictionary)

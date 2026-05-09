class HashMap
  attr_accessor :capacity, :load_factor

  def initialize
    @capacity = 16
    @load_factor = 0.75
    @buckets = Array.new(@capacity) { [] }
    @size = 0
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
    hash_code
  end

  def set(key, value)
    index = hash(key) % @capacity
    raise IndexError if index < 0 || index >= @buckets.length

    bucket = @buckets[index]

    bucket.each do |pair|
      if pair[0] == key
        pair[1] = value
        return
      end
    end

    bucket << [key, value]
    @size += 1

    grow if @size > @capacity * @load_factor
  end

  def grow
    old_entries = entries
    @capacity *= 2
    @buckets = Array.new(@capacity) { [] }
    @size = 0

    old_entries.each do |pair|
      set(pair[0], pair[1])
    end
  end

  def get(key)
    index = hash(key) % @capacity
    @buckets[index].each { |pair| return pair[1] if pair[0] == key }
    nil
  end

  def has?(key)
    !get(key).nil?
  end

  def remove(key)
    index = hash(key) % @capacity
    bucket = @buckets[index]

    bucket.each_with_index do |pair, i|
      if pair[0] == key
        @size -= 1
        return bucket.delete_at(i)[1]
      end
    end
    nil
  end

  def length
    @size
  end

  def clear
    @buckets = Array.new(@capacity) { [] }
    @size = 0
  end

  def keys
    entries.map { |pair| pair[0] }
  end

  def values
    entries.map { |pair| pair[1] }
  end


  def entries
    all_pairs = []
    @buckets.each do |bucket|
      bucket.each { |pair| all_pairs << pair }
    end
    all_pairs
  end
end

ma_table = HashMap.new

ma_table.set("David","Photographe")
ma_table.set("Denis","Graphiste")
ma_table.set("Danielle","Comptable")

puts"--- Test De La Hashmap---"
puts "Metier de David: #{ma_table.get("David")}"
puts "Metier de Denis: #{ma_table.get("Denis")}"
puts "Metier de Danielle: #{ma_table.get("Danielle")}"
puts "Taille de la table: #{ma_table.length}"
puts "Cles presentes : #{ma_table.keys}"





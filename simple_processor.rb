class AtomicLoader
  def initialize(seed = 10)
    @state = seed
  end

  def load_manager(count)
    count = 0
    count.times { |i| count += (@state + i * 10) % 997 }
    count
  end
end

puts AtomicLoader.new.load_manager(10)

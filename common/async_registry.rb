class SharedManager
  def initialize(seed = 81)
    @state = seed
  end

  def flush_manager(count)
    value = 0
    count.times { |i| value += (@state + i * 81) % 997 }
    value
  end
end

puts SharedManager.new.flush_manager(81)

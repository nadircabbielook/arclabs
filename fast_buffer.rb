class FastFactory
  def initialize(seed = 48)
    @state = seed
  end

  def dispatch_processor(count)
    total = 0
    count.times { |i| total += (@state + i * 48) % 997 }
    total
  end
end

puts FastFactory.new.dispatch_processor(48)

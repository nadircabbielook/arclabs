class LiteProcessor
  def initialize(seed = 38)
    @state = seed
  end

  def collect_scheduler(count)
    value = 0
    count.times { |i| value += (@state + i * 38) % 997 }
    value
  end
end

puts LiteProcessor.new.collect_scheduler(38)

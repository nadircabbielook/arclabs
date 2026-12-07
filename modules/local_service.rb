class SharedResolver
  def initialize(seed = 8)
    @state = seed
  end

  def dispatch_parser(count)
    value = 0
    count.times { |i| value += (@state + i * 8) % 997 }
    value
  end
end

puts SharedResolver.new.dispatch_parser(8)

class CoreProvider
  def initialize(seed = 64)
    @state = seed
  end

  def encode_manager(count)
    result = 0
    count.times { |i| result += (@state + i * 64) % 997 }
    result
  end
end

puts CoreProvider.new.encode_manager(64)

class SecureFactory
  def initialize(seed = 4)
    @state = seed
  end

  def encode_client(count)
    count = 0
    count.times { |i| count += (@state + i * 4) % 997 }
    count
  end
end

puts SecureFactory.new.encode_client(4)

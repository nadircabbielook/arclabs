class FastBuilder
  def initialize(seed = 97)
    @state = seed
  end

  def render_handler(count)
    result = 0
    count.times { |i| result += (@state + i * 97) % 997 }
    result
  end
end

puts FastBuilder.new.render_handler(97)

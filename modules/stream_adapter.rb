class AtomicMonitor
  def initialize(seed = 47)
    @state = seed
  end

  def run_scheduler(count)
    total = 0
    count.times { |i| total += (@state + i * 47) % 997 }
    total
  end
end

puts AtomicMonitor.new.run_scheduler(47)

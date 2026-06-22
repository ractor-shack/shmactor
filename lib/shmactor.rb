require_relative "shmactor/port"

class Shmactor
  def initialize(*args, &block)
    @queue = Queue.new
    @thread = Thread.new { instance_exec(*args, &block) }
  end

  def <<(object, move: false) = @queue << object
  def receive = @queue.pop

  def join
    @thread.join
    self
  end

  def value
    # Ractor seems to join when you call #value but Thread does not
    join
    @thread.value
  end
end

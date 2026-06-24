require_relative "shmactor/port"
require_relative "shmactor/closed_error"

class Shmactor
  class << self
    def activate! = @activated = true
    def activated? = @activated
  end

  def initialize(*args, &block)
    @queue = Port.new
    @thread = Thread.new { instance_exec(*args, &block) }
  end

  def send(...) = self.<<(...)
  def <<(object, move: false) = @queue << object
  def receive = @queue.receive
  def default_port = @queue
  def close = @queue.close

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

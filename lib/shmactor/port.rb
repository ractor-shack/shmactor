class Shmactor
  class Port
    def initialize = @queue = Queue.new
    def receive = @queue.pop
    def <<(object, move: false) = @queue << object
  end
end

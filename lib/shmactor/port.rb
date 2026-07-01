require_relative "closed_error"
require_relative "queue"

class Shmactor
  class Port
    def initialize = @queue = Queue.new
    def closed? = @is_closed

    def receive
      validate_not_closed!
      @queue.pop
    end

    def send(object, move: false)
      validate_not_closed!
      @queue << object
    end

    alias << send

    def close
      @is_closed = true
      @queue.close
    end

    private

    def validate_not_closed!
      if closed?
        raise ClosedError, "The port was already closed"
      end
    end
  end
end

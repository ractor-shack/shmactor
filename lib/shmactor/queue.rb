require_relative "closed_error"

class Shmactor
  class Queue < Thread::Queue
    # not sure why we need to do this...
    def initialize_copy(...)
    end
  end
end

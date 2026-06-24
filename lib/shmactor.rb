require_relative "shmactor/port"
require_relative "shmactor/closed_error"

class Shmactor
  class << self
    def activate!(*ractor_classes_to_shmactorize)
      if ractor_classes_to_shmactorize.empty?
        raise ArgumentError, "Must pass a class to Shmactorize. Shmactorizing Ractor directly is too dangerous!"
      end

      ractor_classes_to_shmactorize.each do |ractor_class_name|
        if ractor_class_name.is_a?(Class)
          ractor_class_name = ractor_class_name.name
        end

        set_constant_without_warning(ractor_class_name, Class.new(Shmactor))
      end
    end

    private

    def set_constant_without_warning(constant_name, value)
      old_verbose = $VERBOSE

      begin
        $VERBOSE = nil

        match = /(.*)::(.*)/.match(constant_name)

        if match
          parent_module = Object.const_get(match[1])
          constant_name = match[2]
        else
          parent_module = Object
        end

        parent_module.const_set(constant_name, value)
      ensure
        $VERBOSE = old_verbose
      end
    end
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

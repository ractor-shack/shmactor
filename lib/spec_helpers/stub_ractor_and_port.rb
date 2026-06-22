class Shmactor
  module RSpecHelpers
    def shmactor(klass = Ractor)
      stub_const(klass.name, Shmactor)
      stub_const("#{klass.name}::Port", Shmactor::Port)
    end
  end
end

RSpec.configure do |c|
  c.extend Shmactor::RSpecHelpers
end

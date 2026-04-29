module States
  class Base
    def handle(context, message)
      raise NotImplementedError
    end
  end
end
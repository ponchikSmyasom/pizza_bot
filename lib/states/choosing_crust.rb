require_relative 'base'
module States
    class ChoosingCrust < Base
        attr_accessor :crust

        def initialize
            @crust = nil
        end
    end
end
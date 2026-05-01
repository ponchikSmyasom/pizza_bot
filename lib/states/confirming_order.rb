require_relative 'base'
module States
    class ConfirmingOrder < Base
        def handle(context, message)
            if message.text == 'Готово'
                ['супер', nil]
            else
                ['не готово', nil]
            end
        end
    end
end
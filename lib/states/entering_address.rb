require_relative 'base'
require_relative 'confirming_order'
module States
    class EnteringAddress < Base
        def handle(context, message)
            context.order.address = message.text
            context.order.status = 'подтверждение заказа'
            context.transition_to(States::ConfirmingOrder.new)
            ["ваш заказ: \n#{context.order.to_str}.\nЕсли всё верно нажмите 'Готово'", 
            Telegram::Bot::Types::ReplyKeyboardMarkup.new(
            keyboard: [[{ text: 'Готово' }],[{ text: 'Отмена' }]], one_time_keyboard: true, resize_keyboard: true
            )]
        end
    end
end
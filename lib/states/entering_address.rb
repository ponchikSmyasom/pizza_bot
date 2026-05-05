require_relative 'base'
require_relative 'confirming_order'

module States
    class EnteringAddress < Base
        def handle(context, message)
            context.order.address = message.text
            context.order.status = 'подтверждение заказа'

            valid = validate_address(context.order.address)
            if (valid != nil)
                return validate_address(context.order.address) 
            end
            context.transition_to(States::ConfirmingOrder.new)
            ["ваш заказ: \n#{context.order.to_str}.\nЕсли всё верно нажмите '✅ Подтвердить'", 
                build_confirmation_keyboard]
        end

        private

        def validate_address(addr)
            return ["Адрес не может быть пустым. Введите его ещё раз",nil] if addr.nil? || addr.empty?
            return ["Адрес слишком короткий (минимум 5 символов). Введите его ещё раз",nil] if addr.length < 5
            return ["Адрес слишком длинный (максимум 200 символов). Введите его ещё раз",nil] if addr.length > 200
            unless addr.match?(/\A[а-яА-ЯёЁa-zA-Z0-9\s,.\-\/]+\z/)
                return ["Адрес содержит недопустимые символы. Введите его ещё раз", nil]
            end
            nil
        end

        def build_confirmation_keyboard
        Telegram::Bot::Types::InlineKeyboardMarkup.new(
            inline_keyboard: [
            [
                Telegram::Bot::Types::InlineKeyboardButton.new(
                text: "✅ Подтвердить", callback_data: 'confirm_order'
                ),
                Telegram::Bot::Types::InlineKeyboardButton.new(
                text: "❌ Отменить",   callback_data: 'cancel_order'
                )
            ]
            ]
        )
        end
    end
end
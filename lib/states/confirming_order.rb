require_relative 'base'
require_relative '../../config/database'

module States
    class ConfirmingOrder < Base
        def handle(context, message)
            context.order.status = 'подтверждение заказа'
            if message.text == 'Подтвердить'
                context.order.status = 'заказ подтверждён'
                context.order.save                
                ['Ура!!! Ваш заказ подтверждён. Над ним уже работают. Нажмите /start чтобы начать новый заказ', nil]
            elsif message.text == 'Отменить'
                context.order.status = 'заказ отменён'
                ['Хорошо нажмите /start, чтобы начать новый заказ', nil]
            else
                ["Неизвестная команда. Попробуйте снова \n
                ваш заказ: \n#{context.order.to_str}.\nЕсли всё верно нажмите '✅ Подтвердить'",
                 build_confirmation_keyboard]
            end
        end

        def handle_callback(context, callback_query)
            context.order.status = 'подтверждение заказа'
            data = callback_query.data
            case data
            when 'confirm_order'
                context.order.status = 'заказ подтверждён'
                context.order.save
                ['Ура!!! Ваш заказ подтверждён. Над ним уже работают. Нажмите /start чтобы начать новый заказ', nil]
            when 'cancel_order'
                context.order.status = 'заказ отменён'
                ['Хорошо нажмите /start, чтобы начать новый заказ', nil]
            end 
        end

        private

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
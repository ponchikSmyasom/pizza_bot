require_relative 'base'
require_relative 'choosing_toppings'
module States
    class ChoosingCrust < Base
        CRUSTIES = %w[Традиционное Тонкое].freeze

        def handle(context, message)
            if CRUSTIES.include?(message.text)
                context.order.crust = message.text
                context.transition_to(States::ChoosingToppings.new)
                context.current_state.handle(context, message)
            else
                context.order.status = 'выбор типа теста'
                [ "Вы выбрали размер: #{message.text}. Теперь выберите тип теста: #{CRUSTIES.join(', ')}.
                \nИли /cancel для отмены заказа",
                Telegram::Bot::Types::ReplyKeyboardMarkup.new(
                    keyboard: CRUSTIES.map { |с| [{ text: с }] }, one_time_keyboard: true, resize_keyboard: true
                )
                ]
            end
        end
    end
end
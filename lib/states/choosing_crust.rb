require_relative 'base'
module States
    class ChoosingCrust < Base
        CRUSTIES = %w[Традиционное Тонкое].freeze

        def handle(context, message)
            if CRUSTIES.include?(message.text)
                context.order.size = message.text
                context.transition_to(ChoosingCrust.new)
                context.current_state.handle(context, message)
            else
                [ "Вы выбрали размер: #{message.text}. Теперь выберите тип теста#{CRUSTIES.join(', ')}.",
                Telegram::Bot::Types::ReplyKeyboardMarkup.new(
                    keyboard: CRUSTIES.map { |с| [{ text: с }] }, one_time_keyboard: true, resize_keyboard: true
                )
                ]
            end
        end
    end
end
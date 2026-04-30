require_relative 'base'
require_relative 'choosing_crust'

module States
  class ChoosingSize < Base
    SIZES = %w[Маленькая Средняя Большая].freeze
    

    def handle(context, message)
      if SIZES.include?(message.text)
        context.order.size = message.text
        context.transition_to(ChoosingCrust.new)
        context.current_state.handle(context, message)
      else
        [ "Пожалуйста, выберите размер: #{SIZES.join(', ')}.",
          Telegram::Bot::Types::ReplyKeyboardMarkup.new(
            keyboard: SIZES.map { |s| [{ text: s }] }, one_time_keyboard: true, resize_keyboard: true
          )
        ]
      end
    end
  end
end
require_relative 'base'
require_relative 'choosing_crust'

module States
  class ChoosingSize < Base
    SIZES = %w[Маленькая Средняя Большая].freeze
    CRUSTIES = %w[Традиционное Тонкое].freeze

    def handle(context, message)
      if SIZES.include?(message.text)
        context.order.size = message.text
        context.transition_to(ChoosingCrust.new)
        [ "Вы выбрали размер: #{message.text}. Теперь выберите тип теста.",
          Telegram::Bot::Types::ReplyKeyboardMarkup.new(
            keyboard: CRUSTIES.map { |с| [{ text: с }] }, one_time_keyboard: true, resize_keyboard: true
          )
        ]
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
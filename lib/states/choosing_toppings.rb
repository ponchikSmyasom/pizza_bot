require_relative 'base'
require_relative 'entering_address'
module States
    class ChoosingToppings < Base
        TOPPINGS = %w[соус-томатный соус-барбекю соус-острый чеснок базилик моцарелла пармезан пеперони ананас морепродукты].freeze

        def handle(context, message)
            context.order.status = 'выбор топпинга'
            [ "Выберете топпинги (можно несколько) кнопками ниже. Когда закончите, нажмите «Готово».",
            build_keyboard(context.order.toppings) ]
        end

        def handle_callback(context, callback_query)
            context.order.status = 'выбор топпинга'
            data = callback_query.data
            case data
            when 'topping:done'
                context.transition_to(States::EnteringAddress.new)
                context.order.status = 'выбор адресса'
                ['Отлично, теперь введите адресс доставки(для отмены нажмите /cancel): ', nil]
            when 'topping:cancel'
                context.current_state = nil
                context.order = nil
                ['Хорошо нажмите /start, чтобы начать новый заказ', nil]
            when /^topping:toggle:(.+)$/
                topping = $1
                current = context.order.toppings
                if current.include?(topping)
                    current.delete(topping)
                else
                    current << topping
                end
                ['Выберете топпинги (можно несколько) кнопками ниже. Когда закончите, нажмите «Готово».', build_keyboard(current)]
            else
                ['Неизвестная команда, пожалуйста используйте кнопки ниже', build_keyboard(context.order.toppings)]
            end  
        end

        private

        def build_keyboard(selected)
            selected ||= []
            buttons = TOPPINGS.map do |topping|
                symbol = (selected.include?(topping) ? '✅' : '◻️')
                Telegram::Bot::Types::InlineKeyboardButton.new(
                    text: "#{symbol} #{topping}", 
                    callback_data: "topping:toggle:#{topping}"
                )
            end
            done_btn = Telegram::Bot::Types::InlineKeyboardButton.new(
                    text: "Готово", 
                    callback_data: "topping:done"
            )
            cancel_btn = Telegram::Bot::Types::InlineKeyboardButton.new(
                    text: "Отмена", 
                    callback_data: "topping:cancel"
            )
            Telegram::Bot::Types::InlineKeyboardMarkup.new(inline_keyboard: buttons.each_slice(2).to_a << [done_btn] << [cancel_btn])
        end
    end
end
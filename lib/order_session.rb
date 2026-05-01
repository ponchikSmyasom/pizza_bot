require_relative 'states/choosing_size'
require_relative 'order'

class OrderSession
  attr_accessor :current_state, :order

  def initialize
    @current_state = nil # nil означает не начат
    @order = nil
  end

  def handle(message)
    text = message.text
    if text == '/start' || @current_state.nil?
      @current_state = States::ChoosingSize.new
      @order = Order.new # инициализация пустого заказа
    elsif text == '/cancel'
      @current_state = nil
      @order = nil
      return ["Заказ отменён. Напишите /start, чтобы начать заново.", nil]
    end

    result = @current_state.handle(self, message)
    # handle возвращает [текст, клавиатура] или только текст
    response, markup = result
    [response, markup]
  end

  def handle_callback(callback_query)
    if @current_state.nil?
      return ["Сначала начните заказ командой /start", nil]
    end
    result = @current_state.handle_callback(self, callback_query)
    # handle возвращает [текст, клавиатура] или только текст
    response, markup = result
    [response, markup]
  end

  def transition_to(state_class)
    @current_state = state_class
  end
end
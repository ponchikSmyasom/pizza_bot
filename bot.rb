require 'telegram/bot'
require 'dotenv/load'
require_relative 'lib/order_session'
require_relative 'config/database'

sessions = {} # user_id => OrderSession

#puts "TOKEN: '#{ENV['TELEGRAM_BOT_TOKEN']}'"  # Покажет токен в кавычках

Telegram::Bot::Client.run(ENV['TELEGRAM_BOT_TOKEN']) do |bot|
  bot.listen do |incoming|
    case incoming
    when  Telegram::Bot::Types::Message
      message = incoming
      session = sessions[message.from.id] ||= OrderSession.new
      response_text, markup = session.handle(message)
      bot.api.send_message(chat_id: message.chat.id, text: response_text, reply_markup: markup)

    when Telegram::Bot::Types::CallbackQuery
      callback_query = incoming
      session = sessions[callback_query.from.id] ||= OrderSession.new
      response_text, markup = session.handle_callback(callback_query)
      bot.api.edit_message_text(
        chat_id: callback_query.message.chat.id,
        message_id: callback_query.message.message_id,
        text: response_text,
        reply_markup: markup
      )
      bot.api.answer_callback_query(callback_query_id: callback_query.id)
    end
  end
end
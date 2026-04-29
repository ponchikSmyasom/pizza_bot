require 'telegram/bot'
require 'dotenv/load'
require_relative 'lib/order_session'

sessions = {} # user_id => OrderSession

puts "TOKEN: '#{ENV['TELEGRAM_BOT_TOKEN']}'"  # Покажет токен в кавычках

Telegram::Bot::Client.run(ENV['TELEGRAM_BOT_TOKEN']) do |bot|
  bot.listen do |message|
    session = sessions[message.from.id] ||= OrderSession.new
    response_text, markup = session.handle(message)
    bot.api.send_message(chat_id: message.chat.id, text: response_text, reply_markup: markup)
  end
end
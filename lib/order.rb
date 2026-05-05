require 'sequel'
require 'json'
require_relative '../config/database'

class Order < Sequel::Model

  def before_create
    self.created_at ||= Time.now
  end

  def before_save
    if toppings.is_a?(Array)
      self.toppings = toppings.to_json
    end
    super
  end

  def after_initialize
    super
    if toppings.nil? 
      self.toppings = [] 
    elsif toppings.is_a?(String) || !toppings.empty?
      self.toppings = JSON.parse(toppings)
    end
  end

  def to_str
    "Размер пиццы: #{self.size}\nтип теста: #{self.crust}\nТоппинги: #{self.toppings.join(', ')}\nАдресс: #{self.address}\nСтатус: #{self.status}\nДата создания: #{self.created_at}"
  end
end
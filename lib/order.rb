class Order
  attr_accessor :size, :crust, :toppings, :status, :address, :created_at
  attr_reader :id, :user_id

  def initialize
    @id = nil
    @user_id = nil
    @status = nil
    @size = nil 
    @crust = nil
    @toppings = []
    @address = nil
    @created_at = nil
  end

  def to_str
    "номер заказа: #{@id}\nРазмер пиццы: #{@size}\nтип теста: #{@crust}\nТоппинги: #{@toppings.join(', ')}\nАдресс: #{@address}\nСтатус: #{@status}\nДата создания: #{@created_at}"
  end
end
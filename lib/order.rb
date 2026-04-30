class Order
  attr_accessor :size, :crust
  attr_reader :id, :user_id, :status, :address, :created_at

  def initialize
    @id = nil
    @user_id = nil
    @status = nil
    @size = nil 
    @crust = nil
    @toppings = nil
    @address = nil
    @created_at = nil
  end
end
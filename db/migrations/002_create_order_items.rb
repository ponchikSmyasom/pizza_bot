require 'sequel'

Sequel.migrations do
    change do
        create_table(:orders_item) do
            primary_key :user_id
            Size :size
            Crust :crust
            Toppings :toppings
        end
    end
end
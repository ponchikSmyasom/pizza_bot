require 'sequel'

Sequel.migration do
    change do
        create_table(:orders) do
            primary_key :id
            String :user_id, null: false
            String :status, default: 'в процессе'
            String :size
            String :crust
            String :toppings, default: []  #JSON
            String :address
            DateTime :created_at, default: Sequel::CURRENT_TIMESTAMP
        end
    end
end
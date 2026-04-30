require 'sequel'

Sequel.migrations do
    change do
        create_table(:orders) do
            primary_key :id
            String :user_id, null: false
            String :status, default: 'draft' # draft, confirmed, cancelled
            String :size
            String :crust
            String :toppings, text: true  #JSON
            String :address
            DateTime :created_at, default: Sequel::CURRENT_TIMESTAMP
        end
    end
end
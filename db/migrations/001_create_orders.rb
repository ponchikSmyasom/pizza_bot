require 'sequel'

Sequel.migrations do
    change do
        create_table(:orders) do
            primary_key :user_id
            String :title, null: false
            Status :status, default: false
            Address :address
            DateTime :created_at, default: Sequel::CURRENT_TIMESTAMP
        end
    end
end
require 'sequel'
require 'sqlite3'

DB = Sequel.sqlite('db/pizza_bot.sqlite3')
# Sequel.extension :migration
# Sequel::Migrator.run(DB, 'db/migration')
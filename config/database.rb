require 'sequel'
require 'sqlite3'

DB = Sequel.connect('sequel://blog.db');
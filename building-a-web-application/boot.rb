ENV['SEQUENT_ENV'] ||= 'development'

require './app/web'

ActiveRecord::Base.establish_connection(Sequent.env.to_sym)

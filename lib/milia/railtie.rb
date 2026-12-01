require 'milia'
require 'rails'

module Milia
  class Railtie < Rails::Railtie
    ActiveSupport.on_load(:active_record) do
      include Milia::Base
    end

    ActiveSupport.on_load(:action_controller_base) do
      include Milia::Control
    end

    config.to_prepare do
      require File.dirname(__FILE__) + '/../../app/controllers/registrations_controller'
      require File.dirname(__FILE__) + '/../../app/controllers/sessions_controller'
      require File.dirname(__FILE__) + '/../../app/controllers/passwords_controller'
      require File.dirname(__FILE__) + '/../../app/controllers/confirmations_controller'
    end

    rake_tasks do
      load 'milia/tasks.rb'
    end
  end
end

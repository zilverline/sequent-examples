Rails.application.reloader.to_prepare do
  Sequent.configure do |config|
    config.enable_autoregistration = true
  end
end

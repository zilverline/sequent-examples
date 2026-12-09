require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Blog
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.2

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")
    #
    config.middleware.use Sequent::Util::Web::ClearCache

    # Sequent's event store uses stored procedures, which db/schema.rb cannot hold.
    config.active_record.schema_format = :sql
    # Dump every schema except the ones Sequent's projector replay creates and drops.
    config.active_record.dump_schemas = nil
    ActiveRecord::Tasks::DatabaseTasks.structure_dump_flags = %W[
      --exclude-schema=#{Sequent.configuration.replay_schema_name}
      --exclude-schema=#{Sequent.configuration.archive_schema_name}
    ]
  end
end

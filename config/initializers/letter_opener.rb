# Letter Opener Configuration
#
# This initializer configures letter_opener and letter_opener_web to use
# different storage adapters. Choose one of the following:
#
# 1. FileSystem (default) - stores emails as HTML files
# 2. Database - stores emails in PostgreSQL
# 3. Redis - stores emails in Redis
#
# To switch adapters, set the LETTER_OPENER_STORAGE environment variable:
#   LETTER_OPENER_STORAGE=file_system  (default)
#   LETTER_OPENER_STORAGE=database
#   LETTER_OPENER_STORAGE=redis

storage_adapter = ENV.fetch('LETTER_OPENER_STORAGE', 'file_system').to_sym

LetterOpener.configure do |config|
  config.message_template = :default

  case storage_adapter
  when :file_system
    # FileSystem adapter - stores emails as HTML files
    config.storage_adapter = :file_system
    config.location = Rails.root.join('tmp', 'letter_opener')

  when :database
    # Database adapter - stores emails in PostgreSQL
    config.storage_adapter = :database
    # Database connection is automatically used from ActiveRecord

  when :redis
    # Redis adapter - stores emails in Redis
    config.storage_adapter = :redis
    config.storage_adapter_options = {
      redis: { url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/0') },
      namespace: 'letter_opener',
      ttl: 3600 * 24  # 24 hours
    }

  else
    raise "Unknown storage adapter: #{storage_adapter}. Use file_system, database, or redis."
  end
end

# Configure ActionMailer to use letter_opener_web delivery method
Rails.application.configure do
  config.action_mailer.delivery_method = :letter_opener_web
  config.action_mailer.perform_deliveries = true
end

# letter_opener_web will automatically use letter_opener's storage adapter
LetterOpenerWeb.configure do |config|
  config.letters_location = Rails.root.join('tmp', 'letter_opener')
end

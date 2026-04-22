# Letter Opener App

A standalone Rails application that demonstrates [letter_opener](https://github.com/ryanb/letter_opener) and [letter_opener_web](https://github.com/fgrehm/letter_opener_web) with multiple storage adapters.

## Features

- 📧 Preview emails in browser without sending them
- 💾 **Multiple Storage Backends:**
  - FileSystem (default) - Stores emails as HTML files
  - Database - Stores emails in PostgreSQL
  - Redis - Stores emails in Redis with optional TTL
- 🎨 Beautiful web interface for browsing sent emails
- 🧪 Built-in test mailers for demonstration

## Quick Start

### 1. Install Dependencies

```bash
bundle install
```

### 2. Choose Your Storage Backend

#### Option A: FileSystem (Default)

No additional setup required. Emails will be stored in `tmp/letter_opener`.

```bash
# Start the server
bin/rails server
```

#### Option B: Database

```bash
# Start PostgreSQL (via Docker Compose)
docker compose up -d postgres

# Setup database
bin/rails db:create db:migrate

# Start the server with database storage
LETTER_OPENER_STORAGE=database bin/rails server
```

#### Option C: Redis

```bash
# Start Redis (via Docker Compose)
docker compose up -d redis

# Start the server with Redis storage
LETTER_OPENER_STORAGE=redis bin/rails server
```

### 3. Open Your Browser

Visit [http://localhost:3000](http://localhost:3000)

- Click buttons to send test emails
- View sent emails at [http://localhost:3000/letter_opener](http://localhost:3000/letter_opener)

## Configuration

The app uses the `LETTER_OPENER_STORAGE` environment variable to switch between storage adapters:

```bash
# FileSystem (default)
LETTER_OPENER_STORAGE=file_system bin/rails server

# Database
LETTER_OPENER_STORAGE=database bin/rails server

# Redis
LETTER_OPENER_STORAGE=redis bin/rails server
```

You can also configure Redis connection via environment variable:

```bash
REDIS_URL=redis://localhost:6379/1 LETTER_OPENER_STORAGE=redis bin/rails server
```

## Docker Compose Services

The included `compose.yml` provides:

- **Redis** (port 6379)
- **PostgreSQL** (port 5432)
- **MySQL** (port 3306)

```bash
# Start all services
docker compose up -d

# Start specific service
docker compose up -d redis
docker compose up -d postgres

# Stop all services
docker compose down
```

## Storage Adapter Comparison

| Adapter | Pros | Cons | Best For |
|---------|------|------|----------|
| **FileSystem** | Simple, no dependencies | Limited scalability | Local development |
| **Database** | Persistent, queryable | Requires database | Team sharing, staging |
| **Redis** | Fast, auto-cleanup (TTL) | In-memory only | High-volume testing |

## Development

### Sending Test Emails

The app includes three types of test emails:

1. **Simple Email** - Basic text and HTML
2. **Email with Attachment** - Includes a text file
3. **Rich HTML Email** - Styled with CSS

Access the test interface at [http://localhost:3000/test_emails](http://localhost:3000/test_emails)

### Using in Your Own Code

```ruby
# Send an email
TestMailer.sample_email(to: 'user@example.com').deliver_now

# With attachment
TestMailer.email_with_attachment(to: 'user@example.com').deliver_now

# Rich HTML
TestMailer.rich_email(to: 'user@example.com').deliver_now
```

## Integration with Your Rails App

If you're using Rails, you don't need this standalone app. Instead:

1. Add to your `Gemfile`:

```ruby
group :development do
  gem 'letter_opener'
  gem 'letter_opener_web', '~> 3.0'
end
```

2. Configure in `config/environments/development.rb`:

```ruby
config.action_mailer.delivery_method = :letter_opener_web
config.action_mailer.perform_deliveries = true
```

3. Mount in `config/routes.rb`:

```ruby
mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?
```

4. Configure storage adapter (optional):

```ruby
# config/initializers/letter_opener.rb
LetterOpener.configure do |config|
  config.storage_adapter = :redis  # or :database, :file_system
  config.storage_adapter_options = {
    redis: { url: 'redis://localhost:6379/0' },
    namespace: 'letter_opener',
    ttl: 3600
  }
end
```

## Non-Rails Users

If you're not using Rails, this standalone app is perfect for you! Just:

1. Clone/download this repository
2. Follow the Quick Start instructions above
3. Configure your application to send emails to this app's SMTP interface (if needed)

## Project Structure

```
letter_opener_app/
├── app/
│   ├── controllers/
│   │   └── test_emails_controller.rb  # Test email sending
│   ├── mailers/
│   │   └── test_mailer.rb             # Sample mailers
│   └── views/
│       └── test_emails/               # Web interface
├── config/
│   └── initializers/
│       └── letter_opener.rb           # Storage configuration
├── db/
│   └── migrate/
│       └── *_create_letter_opener_tables.rb  # Database tables
└── compose.yml                        # Docker services
```

## Troubleshooting

### Database connection error

Make sure PostgreSQL is running:

```bash
docker compose up -d postgres
bin/rails db:create db:migrate
```

### Redis connection error

Make sure Redis is running:

```bash
docker compose up -d redis
```

### Emails not appearing

Check your storage adapter configuration in `config/initializers/letter_opener.rb` and ensure the `LETTER_OPENER_STORAGE` environment variable matches your setup.

## Contributing

This is a demonstration app for letter_opener. For issues or contributions to the underlying gems:

- [letter_opener](https://github.com/ryanb/letter_opener)
- [letter_opener_web](https://github.com/fgrehm/letter_opener_web)

## License

MIT License - see individual gem licenses for details.

## Credits

Built with:
- [letter_opener](https://github.com/ryanb/letter_opener) by Ryan Bates
- [letter_opener_web](https://github.com/fgrehm/letter_opener_web) by Fabio Rehm

🤖 Generated with [Claude Code](https://claude.com/claude-code)

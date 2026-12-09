# Blog example

This contains the blog app from the [Building a web application](https://www.sequent.io/docs/building-a-web-application.html) guide.

## Setup your environment

```bash
git clone https://github.com/zilverline/sequent-examples.git
cd building-a-web-application
rbenv install
gem install bundler
bundle install
```

## Initialize the app

The app needs PostgreSQL 16.13 or later. To create the database and its tables:

```
cd building-a-web-application
bundle exec rake sequent:db:migrate
```

This runs the event store migrations of Sequent and the migrations of the app's tables in
`db/migrate`. After upgrading Sequent, copy its new migrations with
`bundle exec rake sequent:install:migrations` and run `sequent:db:migrate` again.

## Start the app

```
cd building-a-web-application
bundle exec rackup -p 4567
```

Open [localhost:4567](http://localhost:4567)

## Testing

To create the test database:

```
cd building-a-web-application
SEQUENT_ENV=test bundle exec rake sequent:db:migrate
```

And running the spec:

```
SEQUENT_ENV=test bundle exec rspec
```

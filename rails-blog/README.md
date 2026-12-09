# Rails & Sequent

This is an example project on how to add Sequent to an existing Rails application.
This Rails application is weblog application created from the 
[Rails Getting Started Guide](https://guides.rubyonrails.org/getting_started.html) 
(up to [deleting an Article](https://guides.rubyonrails.org/getting_started.html#deleting-an-article)).

On top of this, Sequent is added. The example is modified so that Articles in the application are synonymous for 
PostsRecords. This doesn't really makes much sense but it just a demonstration on how to add Sequent to a Rails application.

See [Rails & Sequent](https://sequent.io/docs/rails-sequent.html) for the full step-by-step guide.

## Setup your environment

```bash
git clone https://github.com/zilverline/sequent-examples.git
cd rails-blog
rbenv install
gem install bundler
bundle install
```

## Initialize the app

The app needs PostgreSQL 16.13 or later.

```bash
rails db:create
rails db:migrate
rails s
```

`db/migrate` holds the event store migrations of Sequent, copied with
`bundle exec rake sequent:install:migrations`, next to the migrations of the app's own tables, so
`rails db:migrate` creates the event store, the `view_schema` and the `articles` table. Run
`sequent:install:migrations` again after upgrading Sequent.

Open [http://localhost:3000/articles](http://localhost:3000/articles)

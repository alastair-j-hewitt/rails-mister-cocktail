# Rails Mister Cocktail

Use Ruby 3.3.14, Bundler 2.5.22, PostgreSQL, Node.js and Yarn Classic 1.22.22. Sprockets serves the JavaScript and SCSS. The JavaScript manifest loads jQuery and the Bootstrap 4 bundle, including Popper, once.

## Local setup

Use a local development database for these commands.

```sh
bundle install
yarn install --frozen-lockfile --ignore-scripts
```

Use a new, empty local database for this exercise. Load the checked-in schema with `bin/rails db:create db:schema:load` only on that empty database. Start `bin/rails server` and open `/cocktails/home`.

The historical schema and migrations define different columns and migration dates. Do not replay the migrations on top of that schema. Reconcile the intended model before using a persistent database. The separate `spec` submodule expects additional course features. Its old singular fixture setting is mapped to the current RSpec Rails setting in `test/support/course_fixtures.rb`.

## Production assets

Run the same locked installs before precompiling. Test locally with a disposable key.

```sh
RAILS_ENV=production SECRET_KEY_BASE_DUMMY=1 bin/rails assets:precompile
```

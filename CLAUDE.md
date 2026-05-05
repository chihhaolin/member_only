# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project state

This is a freshly generated Rails 8.1 application (`MemberOnly`). There is **no application code yet** — no models, no business controllers, no routes besides the `/up` health check, no migrations in `db/migrate/`. Treat the repo as a clean scaffold and build features from scratch.

- Ruby: `3.4.6` (see `.ruby-version`)
- Rails: `~> 8.1.3`, `config.load_defaults 8.1`
- Database: SQLite (`storage/*.sqlite3`) for all environments, including production. Production uses **four** SQLite databases: `primary`, `cache`, `queue`, `cable` — each with its own `migrations_paths` (`db/migrate`, `db/cache_migrate`, `db/queue_migrate`, `db/cable_migrate`).
- Frontend: importmap-rails + Turbo + Stimulus (no Node bundler), Propshaft asset pipeline.
- Background infra: Solid Queue (jobs), Solid Cache (Rails.cache), Solid Cable (Action Cable) — all DB-backed via the dedicated SQLite files above. No Redis.
- Deployment: Kamal (`config/deploy.yml`, `.kamal/`), Dockerfile + Thruster.

## Common commands

```bash
bin/setup                     # install gems, prepare DB, clear logs, then start the dev server
bin/setup --skip-server       # same but don't start the server
bin/setup --reset             # also runs db:reset
bin/dev                       # start the Rails server (just execs bin/rails server)

bin/rails test                                    # unit/integration tests (test/ except test/system)
bin/rails test test/models/user_test.rb           # run one file
bin/rails test test/models/user_test.rb:42        # run the test at line 42
bin/rails test:system                             # Capybara/Selenium system tests
bin/rails db:test:prepare test                    # what CI runs

bin/rubocop                   # lint (Omakase style via rubocop-rails-omakase)
bin/rubocop -A                # autocorrect
bin/brakeman                  # static security analysis
bin/bundler-audit             # gem CVE check
bin/importmap audit           # JS dependency CVE check
bin/ci                        # run the full local CI pipeline (see config/ci.rb)
```

`bin/ci` runs setup → rubocop → bundler-audit → importmap audit → brakeman → `rails test` → `db:seed:replant` (in RAILS_ENV=test). System tests are commented out locally but **do** run in GitHub Actions (`.github/workflows/ci.yml`).

## Architecture notes worth knowing before editing

- **Solid Queue runs in-process with Puma by default.** `config/puma.rb` and `config/queue.yml` are wired so jobs execute inside the web server unless `SOLID_QUEUE_IN_PUMA=false`. There is no separate worker to start in development. Use `bin/jobs` only if you want a standalone worker.
- **Multi-database setup is already configured.** When adding migrations for cache/queue/cable schemas, put them under the matching `db/<name>_migrate/` directory and use `--database=cache|queue|cable`. Schemas for the three secondary DBs already exist as `db/{cache,queue,cable}_schema.rb`. The primary DB has no schema yet — the first model migration will create `db/schema.rb`.
- **`config/autoload_lib(ignore: %w[assets tasks])`** — code under `lib/` is autoloaded and eager-loaded (except those subdirs), so new `lib/` modules are available without `require`.
- **Importmap, not a JS bundler.** Add JS deps with `bin/importmap pin <pkg>`; they land in `config/importmap.rb` and are served from `vendor/javascript/`. Do not introduce `package.json`/webpack/esbuild without an explicit reason.
- **Tests run in parallel** (`parallelize(workers: :number_of_processors)` in `test/test_helper.rb`) and `fixtures :all` is on by default. Be aware when writing tests that rely on shared global state.
- **RuboCop config inherits `rubocop-rails-omakase`.** Don't reformat the codebase to a different style; add overrides to `.rubocop.yml` if needed.

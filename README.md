# Layered Rails prayers

Design and review Rails applications using layered architecture principles from
[Layered Design for Ruby on Rails Applications](https://www.packtpub.com/en-us/product/layered-design-for-ruby-on-rails-applications-9781806114221).

This repository is a first-class [pray](https://github.com/kiskolabs/pray) package
and a Ruby gem host package. The gem installs prayer content under `prayers/` so a
consumer Prayfile can declare `gem: "layered-rails-prayers"` (RFC 0122).

## Install pray

```sh
cargo install pray-cli --locked
# or: gem install pray
```

Host-package `gem:` sources need pray 1.27 or newer.

## Use from a Bundler project (recommended)

```ruby
# Gemfile
group :development do
  gem "layered-rails-prayers"
end
```

```sh
bundle install
```

```prayfile
prayfile "1"

source "amkisko", gem: "layered-rails-prayers"

compose "AGENTS.md" do
  pray "amkisko/layered-rails", export: "guidance"
end

tree ".agents/skills" do
  pray "amkisko/layered-rails", export: "skill"
  pray "amkisko/layered-rails", export: "planner"
  pray "amkisko/layered-rails", export: "reviewer"
end
```

Then:

```sh
pray install
```

Pray composes standing rules into `AGENTS.md` and renders the skill tree under
`.agents/skills/`. The planner and reviewer skills ship in the same package.

## Use from a path or git checkout

```prayfile
prayfile "1"

source "amkisko", path: "../layered-rails-prayers/prayers"

compose "AGENTS.md" do
  pray "amkisko/layered-rails", export: "guidance"
end

tree ".agents/skills" do
  pray "amkisko/layered-rails", export: "skill"
  pray "amkisko/layered-rails", export: "planner"
  pray "amkisko/layered-rails", export: "reviewer"
end
```

Or pin a path package directly:

```prayfile
compose "AGENTS.md" do
  pray "amkisko/layered-rails", path: "../layered-rails-prayers/prayers/layered-rails", export: "guidance"
end

tree ".agents/skills" do
  pray "amkisko/layered-rails", path: "../layered-rails-prayers/prayers/layered-rails", export: "skill"
  pray "amkisko/layered-rails", path: "../layered-rails-prayers/prayers/layered-rails", export: "planner"
  pray "amkisko/layered-rails", path: "../layered-rails-prayers/prayers/layered-rails", export: "reviewer"
end
```

## Package contents

| Path | Role |
|------|------|
| `prayers/layered-rails/exports/layered-rails.md` | AGENTS.md fragment (`export: "guidance"`) |
| `prayers/layered-rails/skills/layered-rails/` | Main skill (`SKILL.md`, workflows, references, examples) |
| `prayers/layered-rails/skills/layered-rails-planner/` | Planner skill wrapping the plan workflow |
| `prayers/layered-rails/skills/layered-rails-reviewer/` | Reviewer skill wrapping the review workflow |

Workflows cover architecture analysis, review, specification test, service-layer
audit, callback scoring, god-object analysis, gradual adoption planning, and
ArchSpec setup.

## Develop this package

```sh
bundle install
pray install
pray verify
pray package
```

## License

MIT

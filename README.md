# Find Missing Number

## Prerequisites

The setups steps expect following tools installed on the system:

- Ruby 3.3.3
- rbenv (see below how to install)
- Rspec (see below how to install)
- Homebrew

## Installation

#### 1. `cd` into the project

```ruby
cd find-missing-number
```

#### 2. Execute Ruby script in the terminal with arguments

```ruby
ruby find_missing_number.rb --array ARG_1 --nth ARG_2

# ARG_1 expects an Array wrapped in a string (e.g "[5, 1, 2, 4]")
# ARG_2 expects an Integer (e.g 3)

# Output => "Missing number: 7"
```

## Running RSpec Tests

```ruby
rspec spec/find_missing_number_spec.rb
```

## Installing Ruby using `rbenv`

```ruby
brew install rbenv
```

Add the following command to your ~/.zshrc file to make rbenv load automatically when you open up the Terminal.

```ruby
eval "$(rbenv init -)" >> ~/.zshrc
```

Install Ruby 3.3.3 with the following command:

```ruby
rbenv install 3.3.3
```

Set the ruby version in the project, rehash and then restart the terminal to apply the changes

```ruby
rbenv local 3.3.3
rbenv rehash
```

When typing `ruby -v`, this should be the version:

```ruby
ruby 3.3.3 (2024-06-12 revision f1c7b6f435) [arm64-darwin23]
```

## Installing Rspec

```ruby
gem install rspec
```

## License & Copyright

Licensed under the [MIT License](LICENSE). ©2025 Cláudio Duarte

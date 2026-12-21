# Change Log

## [3.1.0 (2026-12-21)](https://github.com/jlw/rails_simple_params/compare/v3.0.0...v3.1.0)

### Changes

- Reject null bytes by default

## [3.0.0 (2026-12-19)](https://github.com/jlw/rails_simple_params/compare/v2.3.0...v3.0.0)

### Changes

- **Breaking:** `Integer` params are now always parsed as base 10 (octal/hex/binary values rejected)
- **Breaking:** `custom:` must now respond to `#call` and return truthy for valid values
- DRY type maps and near-duplicate classes
- Fix internal validation API (do not rely on initializer side-effects)

## [2.3.0 (2026-11-22)](https://github.com/jlw/rails_simple_params/compare/v2.2.0...v2.3.0)

### Changes

- Remove unnecessary disabling of Style/CaseEquality
- Fix range handling (in:)
- Fix gemspec homepage
- Prevent unexpected `ArgumentError` when using format:
- Prevent `EmptyParameter` when using blank: true
- Fix `BigDecimal` handling
- Raise `InvalidConfiguration` for unsupported types
- Remove useless `Rakefile` with broken spec config
- Fix `Boolean` param regular expressions
- Add anchors to format: example in `README`
- Handle nils consistently (independent of option order)
- Do not rely on `Array` block return values
- Allow min/max length to be identical
- Reject required: empty hashes
- Clean up dead code
- Restore simpler `Rakefile` for gem building

## [2.2.0 (2026-11-21)](https://github.com/jlw/rails_simple_params/compare/v2.1.0...v2.2.0)

### Changes

- Improve style and complexity flagged by Codacy
- Fix dummy app configuration; ensure compatible with Rails 8.1
- Reject file uploads
- Remove testing support for older Ruby/Rails versions

## [2.1.0 (2026-01-28)](https://github.com/jlw/rails_simple_params/compare/v2.0.0...v2.1.0)

### Changes

- Fix format + required handling of empty params
- Fix `asdf` version switcher
- Update ruby versions to test

## [2.0.0 (2025-04-17)](https://github.com/jlw/rails_simple_params/compare/v1.4.0...v2.0.0)

### Changes

- Check param options; refactor exceptions
- Document new exception sub-classes
- Remove italics from `README` type examples
- Standardize single quotes in `README` code examples
- Tweak `README` headers

## [1.4.0 (2025-04-12)](https://github.com/jlw/rails_simple_params/compare/v1.3.1...v1.4.0)

### Changes

- Use `.to eq` consistently (#104)
- Do not try to coerce `""` for numeric & date params
- Fork `rails_param` as `rails_simple_params`

# History inherited from the forked [`rails_param`](https://github.com/nicolasblanco/rails_param) gem

## [1.3.1 (2023-07-07)](https://github.com/jlw/rails_simple_params/compare/v1.3.0...v1.3.1)

### Changes

- Improve CI matrix and bundler management (#89)
- Add Rails 7 to CI and improve configuration (#94)
- Fix transform with default value (#93)
- Update actions/checkout to v3 and switch to ruby/setup-ruby to eliminate warnings (#95)
- Added missing parameter name to InvalidParameterError when coercion validation fails (#98)

## [1.3.0 (2022-01-21)](https://github.com/jlw/rails_simple_params/compare/v1.2.0...v1.3.0)

### Changes

- Keep only necessary rails gem dependencies (#88)

## [1.2.0 (2021-12-16)](https://github.com/jlw/rails_simple_params/compare/v1.1.0...v1.2.0)

### Changes

- Added parameter context support to be able to report error location (#85)

## [1.1.0 (2021-11-24)](https://github.com/jlw/rails_simple_params/compare/v1.0.2...v1.1.0)

### Changes

- Fix handling explicit nil values (#82)

## [1.0.2 (2021-10-19)](https://github.com/jlw/rails_simple_params/compare/v1.0.1...v1.0.2)

### Changes

- Fixes optional array behaviour

## [1.0.1 (2021-09-28)](https://github.com/jlw/rails_simple_params/compare/v1.0.0...v1.0.1)

### Changes

- Fix required parameter regression
- Fix regression in required validator (#77)

## [1.0.0 (2021-09-27)](https://github.com/jlw/rails_simple_params/compare/v0.11.1...v1.0.0)

### Changes

- Refactor of the coercion and validation logic (#62)
- Add GitHub Action to auto-publish on Rubygems after releases (#64)
- Add test case for nested array behavior
- Add Ruby 3 support (#71)
- move recurse to private method
- dropping support for EOL Ruby and Rails versions
- Create UPGRADING.md
- Update README.md

## [0.11.1 (2020-12-29)](https://github.com/jlw/rails_simple_params/compare/v0.11.0...v0.11.1)

### Changes

- Added min/max length validation in README (#58)
- Switches over to GitHub Actions (#61)
- Check param's presence before transforming its value (#60)

## [0.11.0 (2019-09-24)](https://github.com/jlw/rails_simple_params/compare/v0.10.2...v0.11.0)

### Changes

- Custom validation (#53)
- Replace deprecated BigDecimal.new() with BigDecimal() (#50)
- Support 'blank' for ActionController::Parameters (#52)
- Fixes `TypeError` being raised instead of `InvalidParameterError`. (#54)
- Fixes "undefined method `split`" being raised instead of `InvalidParameterError`. (#55)
- Fixes an issue causing default block to override provided value. Fixes #51.

## [0.10.2 (2018-11-07)](https://github.com/jlw/rails_simple_params/compare/v0.10.1...v0.10.2)

### Changes

- Allow custom format for Date, DateTime and Time (#24)
- Allow to customize InvalidParameterError message (#42)
- Update README.md
- Updates condition for Rubygems deployment
- Adds Rails 5 and new rubies to travis matrix (#46)
- Allow :boolean with value false to call transform proc (#36)

## [0.10.1 (2018-09-20)](https://github.com/jlw/rails_simple_params/compare/v0.10.0...v0.10.1)

### Changes

- Fix coerce Array or Hash into other types (#41)
- Refactor coerse method for :booleans (#39)
- Auto deploy and Issue/PR templates (#44)

## [0.10.0 (2017-04-12)](https://github.com/jlw/rails_simple_params/compare/v0.9.0...v0.10.0)

### Changes

- Use latest ruby
- Use Enumerable#include? instead of Hash#member?
- Fix issue with boolean params using a default with block that returns false
- Updates rspec gems and ruby version
- Fix for travis-ci/issues/5239
- Travis should only build on latest 2.x versions
- Build against Rails 4.x only, drops Rails 3
- Builds against 2.2.x and 2.3.x only
- Don't test against jruby
- Managed Rails 5 ActionController::Parameters as Hash
- Add parameter name to error message for easier debugging

## [0.9.0 (2015-09-02)](https://github.com/jlw/rails_simple_params/compare/v0.0.3...v0.9.0)

### Changes

- Readme
- format parameter takes a regexp
- add big decimal conversion add spec for big decimal conversion
- add BigDecimal conversion for formatted currency strings
- set Big decimal precision for strings
- add recursion feature for validating nested attributes add tests for nested attributes
- remove commented code
- change tabs back to 2 spaces to resemble original style
- array validation for primative datatypes array validation for hashes
- add tests for when required array elements are missing
- add documentation for big decimal, nested hashes, and array validation add tests for required arrays and hashes
- Update README.md
- fixed setting default and throwing errors case boolean
- Fix syntax in README
- use check_param_presence? method to check default param

## [0.0.3 (2014-08-07)](https://github.com/jlw/rails_simple_params/compare/v0.0.2...v0.0.3)

### Changes

- Tests, tests, tests, yay
- Readme

## [0.0.2 (2014-08-06)](https://github.com/jlw/rails_simple_params/compare/v0.0.1...v0.0.2)

### Changes

- loosen rails version
- update readme
- Test InvalidParameterError
- Travis conf
- travis ci logo
- removes pry
- logo

## [0.0.1 (2014-08-06)](https://github.com/jlw/rails_simple_params/releases/tag/v0.0.1)

- First release

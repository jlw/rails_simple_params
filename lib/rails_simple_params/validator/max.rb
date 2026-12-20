# frozen_string_literal: true

require_relative 'bound'

module RailsSimpleParams
  class Validator
    class Max < Bound
      bound :max, :>=,
            message: '%<name>s cannot be greater than %<limit>s',
            exception: TooLarge
    end
  end
end

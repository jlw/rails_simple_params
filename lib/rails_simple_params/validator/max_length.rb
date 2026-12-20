# frozen_string_literal: true

require_relative 'bound'

module RailsSimpleParams
  class Validator
    class MaxLength < Bound
      bound :max_length, :>=,
            message: '%<name>s cannot be longer than %<limit>s characters',
            exception: TooLong,
            measure: :length
    end
  end
end

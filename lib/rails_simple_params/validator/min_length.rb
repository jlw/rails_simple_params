# frozen_string_literal: true

require_relative 'bound'

module RailsSimpleParams
  class Validator
    class MinLength < Bound
      bound :min_length, :<=,
            message: '%<name>s cannot be shorter than %<limit>s characters',
            exception: TooShort,
            measure: :length
    end
  end
end

# frozen_string_literal: true

require_relative 'bound'

module RailsSimpleParams
  class Validator
    class Min < Bound
      bound :min, :<=,
            message: '%<name>s cannot be less than %<limit>s',
            exception: TooSmall
    end
  end
end

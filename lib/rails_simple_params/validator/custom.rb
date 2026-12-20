# frozen_string_literal: true

module RailsSimpleParams
  class Validator
    class Custom < Validator
      def valid_value?
        options[:custom].call(value)
      end

      private

      def error_message
        "#{name} is invalid"
      end
    end
  end
end

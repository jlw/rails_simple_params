# frozen_string_literal: true

module RailsSimpleParams
  class Validator
    # Shared implementation of the :min, :max, :min_length, and :max_length validators.
    class Bound < Validator
      class << self
        attr_reader :option_key, :comparison, :measure, :message, :exception

        private

        def bound(option_key, comparison, message:, exception:, measure: :itself)
          @option_key = option_key
          @comparison = comparison
          @message = message
          @exception = exception
          @measure = measure
        end
      end

      def valid_value?
        value.nil? || limit.public_send(self.class.comparison, value.public_send(self.class.measure))
      end

      private

      def limit
        options[self.class.option_key]
      end

      def error_message
        format(self.class.message, name:, limit:)
      end

      def exception_class
        self.class.exception
      end
    end
  end
end

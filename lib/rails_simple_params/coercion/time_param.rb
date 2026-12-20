# frozen_string_literal: true

module RailsSimpleParams
  class Coercion
    class TimeParam < Base
      def coerce
        validate_arguments!

        return nil if param == '' # e.g. from an empty field in an HTML form

        return type.strptime(param, options[:format]) if options[:format].present?

        type.parse(param)
      end

      private

      def validate_arguments!
        raise ArgumentError unless type.respond_to?(:parse)
      end
    end
  end
end

# frozen_string_literal: true

module RailsSimpleParams
  class Coercion
    class HashParam < Base
      def coerce
        validate_arguments!

        return param if param.is_a?(ActionController::Parameters)
        raise ArgumentError unless param.respond_to?(:split)

        Hash[param.split(options[:delimiter] || ',').map { |c| c.split(options[:separator] || ':') }] # rubocop:disable Style/HashConversion
      end

      private

      def validate_arguments!
        raise ArgumentError unless type == Hash
      end
    end
  end
end

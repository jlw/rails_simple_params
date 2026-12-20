# frozen_string_literal: true

module RailsSimpleParams
  class Coercion
    class IntegerParam < Base
      def coerce
        return nil if param == '' # e.g. from an empty field in an HTML form

        # Parse strings as base 10 so '010' is 10 (not octal 8), '08' is valid, and '0x1A' is rejected.
        param.is_a?(String) ? Integer(param, 10) : Integer(param)
      end
    end
  end
end

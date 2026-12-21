# frozen_string_literal: true

module RailsSimpleParams
  class Validator
    # Rejects raw input containing a null byte (unless allow_null_bytes: true). Unlike the other validators, this runs
    # on the value as received, before coercion, because some coercions (e.g. Time.parse) silently truncate at a null
    # byte. Array and Hash values are scanned deeply (keys included).
    class NullByte < Validator
      NULL_BYTE = "\0"

      def valid_value?
        options[:allow_null_bytes] || !null_byte?(value)
      end

      private

      def error_message
        "#{name} cannot contain null bytes"
      end

      def exception_class
        RailsSimpleParams::NullByte
      end

      def null_byte?(element)
        case element
        when String then element.include?(NULL_BYTE)
        when Array then element.any? { |e| null_byte?(e) }
        when Hash, ActionController::Parameters then element.each_pair.any? { |k, v| null_byte?(k) || null_byte?(v) }
        else false
        end
      end
    end
  end
end

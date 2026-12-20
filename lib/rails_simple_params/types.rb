# frozen_string_literal: true

require 'bigdecimal'
require 'date'

module RailsSimpleParams
  TYPE_KEYS = {
    Integer => :integer,
    Float => :float,
    String => :string,
    Array => :array,
    Hash => :hash,
    BigDecimal => :big_decimal,
    Date => :time,
    DateTime => :time,
    Time => :time,
    TrueClass => :boolean,
    FalseClass => :boolean,
    boolean: :boolean
  }.freeze

  # Returns the class in +namespace+ (i.e. Coercion/ConfigCheck) that handles +type+, or nil if +type+ is not supported.
  def self.type_class(namespace, type)
    return unless (key = TYPE_KEYS[type])

    namespace.const_get("#{key.to_s.split('_').map(&:capitalize).join}Param", false)
  end
end

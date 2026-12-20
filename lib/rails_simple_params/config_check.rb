# frozen_string_literal: true

module RailsSimpleParams
  class ConfigCheck
    def self.validate!(param, type, options)
      klass = RailsSimpleParams.type_class(ConfigCheck, type) ||
              raise(InvalidConfiguration.new("#{type.inspect} is not a supported type for #{param}", param:))
      klass.new(param:, type:, options:).validate!
    end
  end
end

# frozen_string_literal: true

module RailsSimpleParams
  class ConfigCheck
    def initialize(param, type, options)
      klass_for(param, type).new(param: param, options: options, type: type)
    end

    private

    def klass_for(param, type)
      RailsSimpleParams.type_class(ConfigCheck, type) ||
        raise(InvalidConfiguration.new("#{type.inspect} is not a supported type for #{param}", param:))
    end
  end
end

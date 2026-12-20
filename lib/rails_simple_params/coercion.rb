# frozen_string_literal: true

module RailsSimpleParams
  class Coercion
    attr_reader :coercion

    def initialize(param, type, options)
      @coercion = klass_for(type).new(param: param, options: options, type: type)
    end

    def coerce
      coercion.coerce
    end

    private

    def klass_for(type)
      RailsSimpleParams.type_class(Coercion, type) || raise(TypeError)
    end
  end
end

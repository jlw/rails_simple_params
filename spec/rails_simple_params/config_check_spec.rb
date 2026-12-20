require 'spec_helper'

describe RailsSimpleParams::ConfigCheck do
  describe '.validate!' do
    it 'returns without error for valid options' do
      expect { described_class.validate!('foo', Integer, { min: 1, max: 10 }) }.to_not raise_error
    end

    it 'raises InvalidConfiguration for invalid options' do
      expect { described_class.validate!('foo', Integer, { format: /x/ }) }.to(
        raise_error(RailsSimpleParams::InvalidConfiguration, 'Integer param (foo) does not allow :format')
      )
    end

    it 'raises InvalidConfiguration for an unsupported type' do
      expect { described_class.validate!('foo', Symbol, {}) }.to(
        raise_error(RailsSimpleParams::InvalidConfiguration, 'Symbol is not a supported type for foo')
      )
    end
  end

  describe RailsSimpleParams::ConfigCheck::IntegerParam do
    subject { described_class.new(param: 'foo', type: Integer, options: { format: /x/ }) }

    it 'does not validate on construction' do
      expect { subject }.to_not raise_error
    end

    it 'validates on #validate!' do
      expect { subject.validate! }.to raise_error(RailsSimpleParams::InvalidConfiguration)
    end
  end
end

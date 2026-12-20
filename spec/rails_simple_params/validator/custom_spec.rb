require 'spec_helper'

describe RailsSimpleParams::Validator::Custom do
  let(:custom_validation) { :even?.to_proc }
  let(:name)              { 'foo' }
  let(:options)           { { custom: custom_validation } }
  let(:type)              { Integer }
  let(:parameter) do
    RailsSimpleParams::Parameter.new(
      name: name,
      value: value,
      options: options,
      type: type
    )
  end

  subject { described_class.new(parameter) }

  describe '#validate!' do
    context 'the predicate returns true' do
      let(:value) { 50 }

      it_behaves_like 'does not raise error'
    end

    context 'the predicate returns a truthy non-boolean value' do
      let(:custom_validation) { ->(v) { v.to_s.index('5') } }
      let(:value)             { 50 }

      it_behaves_like 'does not raise error'
    end

    context 'the predicate returns false' do
      let(:value)         { 51 }
      let(:error_message) { 'foo is invalid' }

      it_behaves_like 'raises InvalidParameter'

      it 'sets the param name on the error' do
        expect { subject.validate! }.to raise_error(RailsSimpleParams::InvalidParameter) do |error|
          expect(error.param).to eq 'foo'
        end
      end
    end

    context 'the predicate returns nil' do
      let(:custom_validation) { ->(v) { v.to_s.index('9') } }
      let(:value)             { 50 }
      let(:error_message)     { 'foo is invalid' }

      it_behaves_like 'raises InvalidParameter'
    end

    context 'the predicate returns false and a :message is given' do
      let(:options)       { { custom: custom_validation, message: 'foo must be even' } }
      let(:value)         { 51 }
      let(:error_message) { 'foo must be even' }

      it_behaves_like 'raises InvalidParameter'
    end

    context 'the callable raises its own error' do
      let(:custom_validation) do
        ->(v) { v.even? || raise(RailsSimpleParams::OutOfRange, 'Number is not even') }
      end
      let(:value) { 51 }

      it 'propagates that error' do
        expect { subject.validate! }.to raise_error(RailsSimpleParams::OutOfRange, 'Number is not even')
      end
    end
  end
end

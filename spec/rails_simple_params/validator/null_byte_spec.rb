require 'spec_helper'

describe RailsSimpleParams::Validator::NullByte do
  let(:name)    { 'foo' }
  let(:options) { {} }
  let(:type)    { String }
  let(:parameter) do
    RailsSimpleParams::Parameter.new(
      name: name,
      value: value,
      options: options,
      type: type
    )
  end

  subject { described_class.new(parameter) }

  describe '#valid!' do
    let(:error_message) { 'foo cannot contain null bytes' }

    shared_examples 'rejects' do
      it 'raises NullByte' do
        expect { subject.valid! }.to raise_error(RailsSimpleParams::NullByte, error_message) { |error|
          expect(error.param).to eq 'foo'
        }
      end

      context 'with allow_null_bytes: true' do
        let(:options) { { allow_null_bytes: true } }

        it('does not raise') { expect { subject.valid! }.to_not raise_error }
      end

      context 'with allow_null_bytes: false' do
        let(:options) { { allow_null_bytes: false } }

        it('raises NullByte') { expect { subject.valid! }.to raise_error(RailsSimpleParams::NullByte) }
      end
    end

    shared_examples 'accepts' do
      it('does not raise') { expect { subject.valid! }.to_not raise_error }
    end

    {
      'nil' => nil,
      'a plain string' => 'bar',
      'an empty string' => '',
      'an integer' => 42,
      'a clean array' => %w[a b],
      'a clean hash' => { 'a' => 'b' },
      'clean ActionController::Parameters' => ActionController::Parameters.new('a' => ['b'])
    }.each do |description, input|
      context "with #{description}" do
        let(:value) { input }

        it_behaves_like 'accepts'
      end
    end

    {
      'a string' => "bar\0",
      'a string with only a null byte' => "\0",
      'a binary string' => "bar\0baz".b,
      'an array element' => ['a', "b\0"],
      'a nested array element' => ['a', ["b\0"]],
      'a hash value' => { 'a' => "b\0" },
      'a hash key' => { "a\0" => 'b' },
      'a nested hash value' => { 'a' => { 'b' => ["c\0"] } },
      'ActionController::Parameters' => ActionController::Parameters.new('a' => { 'b' => "c\0" })
    }.each do |description, input|
      context "with a null byte in #{description}" do
        let(:value) { input }

        it_behaves_like 'rejects'
      end
    end

    context 'with a custom :message' do
      let(:value)   { "bar\0" }
      let(:options) { { message: 'no nulls' } }

      it 'uses the custom message' do
        expect { subject.valid! }.to raise_error(RailsSimpleParams::NullByte, 'no nulls')
      end
    end
  end
end

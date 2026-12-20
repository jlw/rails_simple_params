require 'spec_helper'

describe RailsSimpleParams::Coercion::IntegerParam do
  describe '#coerce' do
    let(:type)    { Integer }
    let(:options) { {} }
    subject { described_class.new(param: param, type: type, options: options) }

    shared_examples 'does not raise an error' do
      it 'does not raise an error' do
        expect { subject.coerce }.to_not raise_error
      end
    end

    shared_examples 'raises ArgumentError' do
      it 'raises ArgumentError' do
        expect { subject.coerce }.to raise_error ArgumentError
      end
    end

    shared_examples 'returns an Integer' do
      it 'returns the param as an Integer' do
        expect(subject.coerce).to eq 19
      end
    end

    shared_examples 'returns nil' do
      it 'returns the param as a nil value' do
        expect(subject.coerce).to be nil
      end
    end

    context 'param is a valid value' do
      let(:param) { '19' }

      it_behaves_like 'does not raise an error'
      it_behaves_like 'returns an Integer'
    end

    context 'param is blank (e.g. empty field in an HTML form)' do
      let(:param) { '' }

      it_behaves_like 'does not raise an error'
      it_behaves_like 'returns nil'
    end

    context 'param is invalid value' do
      let(:param) { 'notInteger' }

      it_behaves_like 'raises ArgumentError'
    end

    context 'param has a leading zero' do
      let(:param) { '019' }

      it_behaves_like 'returns an Integer'
    end

    context 'param has a leading zero and a digit that is invalid in octal' do
      let(:param) { '08' }

      it 'parses the param as base 10' do
        expect(subject.coerce).to eq 8
      end
    end

    context 'param is a negative number with a leading zero' do
      let(:param) { '-010' }

      it 'parses the param as base 10' do
        expect(subject.coerce).to eq(-10)
      end
    end

    %w[0x13 0b10011 0o23].each do |literal|
      context "param is a non-decimal literal (#{literal})" do
        let(:param) { literal }

        it_behaves_like 'raises ArgumentError'
      end
    end

    context 'param is already an Integer (e.g. from a JSON body)' do
      let(:param) { 19 }

      it_behaves_like 'returns an Integer'
    end
  end
end

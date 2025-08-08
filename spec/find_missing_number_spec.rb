require './find_missing_number'
require 'rspec'

RSpec.describe "Find Missing Number" do
  describe 'when valid params' do
    let(:array) { [4, 3, 6, 2, 1, 7, 9] }
    let(:empty_sequence) { [] }

    it 'returns the 1st missing number' do
      expect(find_missing_number(array, nth: 1)).to eq(5)
    end

    it 'returns the 1st missing number without nth arg' do
      expect(find_missing_number(array)).to eq(5)
    end

    it 'returns the 2nd missing number' do
      expect(find_missing_number(array, nth: 2)).to eq(8)
    end

    it 'returns the 3rd missing number' do
      expect(find_missing_number(array, nth: 3)).to eq(10)
    end

    it 'returns the 100th missing number' do
      expect(find_missing_number(array, nth: 100)).to eq(107)
    end

    it 'does not return a negative number' do
      expect(find_missing_number(array, nth: 1)).to be > 0
    end

   it 'does not return a number that is part of sequence array' do
      expect(find_missing_number(array)).not_to eq(1)
    end
  end

  describe 'when invalid params' do
    let(:valid_array) { [4, 3, 6, 2, 1, 7, 9] }
    let(:invalid_array) { [4, 0] }
    let(:undefined_array) { nil }
    let(:empty_sequence) { [] }

    it 'raises invalid sequence exception' do
      expect { find_missing_number(invalid_array) }.to raise_error(InvalidSequence)
    end

    it 'raises invalid array exception' do
      expect { find_missing_number(undefined_array) }.to raise_error(InvalidArray)
    end

    it 'raises invalid nth exception' do
      expect { find_missing_number(valid_array, nth: -1) }.to raise_error(InvalidNth)
    end

    it 'raises zero nth exception' do
      expect { find_missing_number(valid_array, nth: 0) }.to raise_error(ZeroNth)
    end

    it 'raises ArgumentError for empty params' do
      expect { find_missing_number }.to raise_error(ArgumentError)
    end
  end
end

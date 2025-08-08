#!/usr/bin/env ruby

require 'optparse'
require 'json'

class InvalidArray < StandardError; end
class InvalidSequence < StandardError; end
class InvalidNth < StandardError; end
class ZeroNth < StandardError; end

# Function to check for exceptions in the input array and nth value
# Raises exceptions if the array is invalid or if nth is not a positive integer
def check_for_exceptions(arr, nth)
  raise InvalidArray, "Array must be non-empty" if arr.nil?
  raise InvalidSequence, "Sequence must start with 1" if !arr.nil? && !arr.include?(1)
  raise InvalidNth, "nth must be positive" if nth && nth.negative?
  raise ZeroNth, "nth must be greater than or equal to 1" if nth && nth.zero?
end

# Function to find the nth missing number in a sorted array
# If nth is not provided, it defaults to 1 (the first missing number)
def find_missing_number(arr, nth: 1)
  check_for_exceptions(arr, nth)

  return 0 unless arr.any?

  nth = nth || 1

  arr = arr.map(&:to_i).sort
  missing_numbers = ((arr.first..arr.last).to_a - arr)

  if nth > missing_numbers.size
    missing_numbers += ((arr.last + 1)..(arr.last + nth - missing_numbers.size)).to_a
  end

  missing_numbers[nth - 1]
end

if __FILE__ == $0 # This block will only run if the script is executed directly
  begin
    options = {}

    opt_parser = OptionParser.new do |opts|
      opts.banner = "Usage: find_missing_number.rb [--array, --nth]"

      opts.on("-a ARG", "--array ARG", Array) do |v|
        options[:array] = JSON.parse(v.join(','))
      end

      opts.on("-n ARG", "--nth ARG", Integer) do |v|
        options[:nth] = v.to_i
      end
    end

    opt_parser.parse!

    @arr = options[:array]
    @nth = options[:nth]

    missing_number = find_missing_number(@arr, nth: @nth)

    p "Missing number: #{missing_number}"
  rescue InvalidArray, InvalidSequence, InvalidNth, ZeroNth, ArgumentError => e
    p "Error: #{e.message}"
  end
end

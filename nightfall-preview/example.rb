# frozen_string_literal: true
# Modules, mixins, refinements, pattern matching, blocks and heredocs.

module Nightfall
    module Formatting
        refine String do
            def quoted = %("#{self}")
        end
    end

    Color = Data.define(:name, :value, :tags) do
        def describe
            "#{name.to_s.upcase}: #{value} [#{tags.join(", ")}]"
        end
    end

    class Palette
        include Enumerable

        attr_reader :colors

        def initialize(colors)
            @colors = colors.map do |name, value|
                Color.new(name:, value:, tags: [:preview, :dark])
            end
        end

        def each(&block)
            return enum_for(__method__) unless block
            colors.each(&block)
        end
    end
end

using Nightfall::Formatting

palette = Nightfall::Palette.new({
    background: "#11131B",
    foreground: "#F8F8F2",
    accent: "#7DD3FC"
})

hex = /\A\#(?<red>[0-9a-f]{2})(?<green>[0-9a-f]{2})(?<blue>[0-9a-f]{2})\z/i

palette.each do |color|
    case color

    in name: :accent, value: hex
        puts "#{color.describe} → #{Regexp.last_match[:blue]}"

    in name:, value: String
        puts "#{name}: #{value.quoted}"
    end
end

report = <<~TEXT
    Tokens: #{palette.count}
    Keys: #{palette.map(&:name).join(", ")}
TEXT

puts report

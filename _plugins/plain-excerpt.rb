# frozen_string_literal: true

module ChbExcerpt
  # The index has no MathJax. Keep simple expressions readable and skip TeX commands.
  def chb_plain_excerpt(text)
    text.gsub(/\$\$.*?\$\$|\\\[.*?\\\]/m, " ")
        .gsub(/\$([^$]+)\$|\\\((.*?)\\\)/m) do
          formula = Regexp.last_match(1) || Regexp.last_match(2)
          plain = formula.gsub(/\^2\b/, "²").gsub(/\^3\b/, "³")
          plain.match?(/[\\_{}^]/) ? "…" : plain
        end
        .gsub(/\s+/, " ").strip
  end
end

Liquid::Template.register_filter(ChbExcerpt)

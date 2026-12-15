require "bigdecimal"

# Small money helpers on BigDecimal (a gem with a C extension).
module Money
  # The sum of the amounts, as a BigDecimal.
  def self.total(amounts)
    amounts.map { |a| BigDecimal(a.to_s) }.sum(BigDecimal("0"))
  end

  # The amount with tax added, rounded to cents.
  def self.with_tax(amount, rate)
    (BigDecimal(amount.to_s) * (BigDecimal("1") + BigDecimal(rate.to_s))).round(2)
  end
end

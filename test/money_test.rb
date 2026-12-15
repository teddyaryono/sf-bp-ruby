require "minitest/autorun"
require "money"

class MoneyTest < Minitest::Test
  def test_total_is_exact
    assert_equal BigDecimal("0.3"), Money.total(["0.1", "0.2"])
  end

  def test_with_tax
    assert_equal BigDecimal("110.00"), Money.with_tax("100", "0.1")
  end
end

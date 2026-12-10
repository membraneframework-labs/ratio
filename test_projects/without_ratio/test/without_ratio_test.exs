defmodule WithoutRatioTest do
  use ExUnit.Case, async: true

  # Example used by a module-doc doctest in the Ratio module
  defmodule IDoAlotOfMathHere do
    defdelegate numerator <~> denominator, to: Ratio, as: :new
    use Numbers, overload_operators: true

    def calculate(input) do
      num = input <~> 2
      result = num * 2 + (3 <~> 4) * 5.0
      result / 2
    end
  end

  doctest Ratio
  doctest Ratio.FloatConversion

  test "ratio_fork defines the Ratio modules" do
    assert Application.spec(:ratio) == nil

    for module <- [Ratio, Ratio.FloatConversion, Ratio.DecimalConversion] do
      assert Code.ensure_loaded?(module)
      assert Application.get_application(module) == :ratio_fork
    end
  end

  test "Ratio does arithmetic on rational numbers" do
    assert Ratio.add(Ratio.new(1, 2), Ratio.new(1, 3)) == Ratio.new(5, 6)
    assert Ratio.sub(Ratio.new(1, 2), Ratio.new(1, 3)) == Ratio.new(1, 6)
    assert Ratio.mult(Ratio.new(2, 3), Ratio.new(3, 4)) == Ratio.new(1, 2)
    assert Ratio.div(Ratio.new(1, 2), Ratio.new(1, 4)) == Ratio.new(2, 1)
    assert Ratio.compare(Ratio.new(1, 3), Ratio.new(1, 2)) == :lt
    assert Ratio.new(0.75) == Ratio.new(3, 4)
    assert Ratio.to_float(Ratio.new(1, 4)) == 0.25
  end

  test "Ratio works with Decimal 3" do
    assert :decimal |> Application.spec(:vsn) |> to_string() |> Version.match?("~> 3.0")

    assert Ratio.new(Decimal.new("1.5")) == Ratio.new(3, 2)
    assert Ratio.new(Decimal.new("0.5"), Decimal.new("0.25")) == Ratio.new(2, 1)
    assert Ratio.DecimalConversion.decimal_to_rational(Decimal.new("-0.125")) == Ratio.new(-1, 8)
    assert Numbers.add(Ratio.new(1, 2), Decimal.new("0.25")) == Ratio.new(3, 4)
    assert Numbers.mult(Ratio.new(2, 3), Decimal.new("1.5")) == Ratio.new(1, 1)
  end
end

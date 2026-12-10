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

  test "Ratio works with Decimal 3" do
    assert :decimal |> Application.spec(:vsn) |> to_string() |> Version.match?("~> 3.0")

    assert Ratio.new(Decimal.new("1.5")) == Ratio.new(3, 2)
    assert Numbers.add(Ratio.new(1, 2), Decimal.new("0.25")) == Ratio.new(3, 4)
  end
end

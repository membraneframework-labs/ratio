if RatioFork.CompileGuard.defines_ratio?() do
  if Code.ensure_loaded?(Decimal) do
    defmodule Ratio.DecimalConversion do
      @moduledoc """
      This module comes from [`ratio_fork`](https://hex.pm/packages/ratio_fork), a copy of [`ratio`](https://hex.pm/packages/ratio) 4.0.1 that also works with Decimal 3.
      `ratio_fork` defines it only when `ratio` is not a dependency of the project.
      Otherwise it comes from `ratio`, and both behave the same.
      """

      def decimal_to_rational(%Decimal{coef: coef, exp: 0, sign: sign}) do
        numerator = coef * sign
        Ratio.new(numerator)
      end

      def decimal_to_rational(%Decimal{coef: coef, exp: exp, sign: sign}) do
        numerator = coef * sign
        denominator = Ratio.pow(Ratio.new(10), exp * -1)
        Ratio.new(numerator, denominator)
      end
    end
  end
end

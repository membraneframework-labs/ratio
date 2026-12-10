defmodule WithRatioTest do
  use ExUnit.Case, async: true

  test "ratio_fork leaves the Ratio modules to ratio" do
    assert Application.spec(:ratio_fork, :modules) == [RatioFork.CompileGuard]

    for module <- [Ratio, Ratio.FloatConversion, Ratio.DecimalConversion] do
      assert Code.ensure_loaded?(module)
      assert Application.get_application(module) == :ratio
    end
  end
end

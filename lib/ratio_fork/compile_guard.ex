defmodule RatioFork.CompileGuard do
  @moduledoc false

  # The check looks for ratio.app and not for the Ratio module, because the Ratio module
  # that ratio_fork compiled earlier stays on the code path during an incremental recompilation.
  @spec defines_ratio?() :: boolean()
  def defines_ratio?() do
    :code.where_is_file(~c"ratio.app") == :non_existing
  end
end

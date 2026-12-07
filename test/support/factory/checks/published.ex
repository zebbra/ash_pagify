defmodule AshPagify.Factory.Checks.Published do
  @moduledoc false
  use Ash.Policy.Check

  @impl true
  def describe(_opts), do: "record is published"

  @impl true
  def strict_check(_actor, _authorizer, _opts), do: {:ok, :unknown}

  @impl true
  def check(_actor, records, _context, _opts), do: Enum.filter(records, & &1.published)
end

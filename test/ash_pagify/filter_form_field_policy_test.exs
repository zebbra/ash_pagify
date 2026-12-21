defmodule AshPagify.FilterFormFieldPolicyTest do
  @moduledoc false
  use ExUnit.Case, async: false

  alias AshPagify.Factory.Employee
  alias AshPagify.FilterForm

  @staff %{id: "staff", admin: false}
  @admin %{id: "admin", admin: true}

  setup do
    alice = Ash.create!(Employee, %{name: "alice", salary: 250_000}, authorize?: false)
    Ash.create!(Employee, %{name: "bob", salary: 60_000, manager_id: alice.id}, authorize?: false)
    :ok
  end

  defp names(params, actor) do
    form = FilterForm.new(Employee, params: params)

    Employee
    |> FilterForm.filter!(form)
    |> Ash.read!(actor: actor)
    |> Enum.map(& &1.name)
    |> Enum.sort()
  end

  test "a filter on an attribute the actor cannot see does not reveal its value" do
    params = %{field: "salary", operator: "greater_than", value: "200000"}

    assert names(params, @staff) == []
    assert names(params, @admin) == ["alice"]
  end

  test "a filter on an attribute of a related resource the actor cannot see does not reveal its value" do
    params = %{field: "salary", path: "manager", operator: "greater_than", value: "200000"}

    assert names(params, @staff) == []
    assert names(params, @admin) == ["bob"]
  end

  test "a filter on an aggregate the actor cannot see does not reveal its value" do
    params = %{field: "reports_salary", operator: "greater_than", value: "50000"}

    assert names(params, @staff) == []
    assert names(params, @admin) == ["alice"]
  end
end

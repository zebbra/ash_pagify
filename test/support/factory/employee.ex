defmodule AshPagify.Factory.Employee do
  @moduledoc false
  use Ash.Resource,
    domain: AshPagify.Factory.Domain,
    data_layer: Ash.DataLayer.Ets,
    authorizers: [Ash.Policy.Authorizer]

  ets do
    private? true
  end

  attributes do
    uuid_primary_key :id
    attribute :name, :string, public?: true
    attribute :salary, :integer, public?: true
  end

  field_policies do
    field_policy [:salary, :reports_salary] do
      authorize_if actor_attribute_equals(:admin, true)
    end

    field_policy :* do
      authorize_if always()
    end
  end

  relationships do
    belongs_to :manager, __MODULE__, public?: true
    has_many :reports, __MODULE__, destination_attribute: :manager_id, public?: true
  end

  aggregates do
    sum :reports_salary, :reports, :salary, public?: true
  end

  actions do
    defaults [:read, :destroy, create: [:name, :salary, :manager_id]]
  end

  policies do
    policy always() do
      authorize_if always()
    end
  end
end

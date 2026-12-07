defmodule AshPagify.Factory.Draft do
  @moduledoc false
  use Ash.Resource,
    data_layer: Ash.DataLayer.Ets,
    domain: AshPagify.Factory.Domain,
    authorizers: [Ash.Policy.Authorizer]

  ets do
    private? true
  end

  attributes do
    uuid_primary_key :id
    attribute :name, :string, allow_nil?: false, public?: true
    attribute :published, :boolean, allow_nil?: false, default: false, public?: true
  end

  actions do
    default_accept :*
    defaults [:create]

    read :read do
      primary? true
      pagination offset?: true, default_limit: 15, countable: true, required?: false
    end
  end

  code_interface do
    define :read
    define :create
  end

  policies do
    policy action_type(:create) do
      authorize_if always()
    end

    policy action_type(:read) do
      access_type :runtime
      authorize_if AshPagify.Factory.Checks.Published
    end
  end
end

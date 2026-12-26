defmodule OMS.Repo do
  use Ecto.Repo,
    otp_app: :oms,
    adapter: Ecto.Adapters.Postgres
end

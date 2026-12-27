defmodule OMS.Content.Page do
  use Ecto.Schema
  import Ecto.Changeset

  schema "pages" do
    field :title, :string
    field :subtitle, :string
    field :raw_body, :string
    field :body, :string
    field :number_of_times_loaded, :integer, default: 0

    field :user_id, :id

    field :published_at, :utc_datetime
    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(page, attrs, user_scope) do
    page
    |> cast(attrs, [:title, :subtitle, :raw_body, :body, :number_of_times_loaded, :published_at])
    |> validate_required([:title, :subtitle, :raw_body, :published_at])
    |> put_change(:user_id, user_scope.user.id)
  end
end

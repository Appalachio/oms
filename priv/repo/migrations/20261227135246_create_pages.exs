defmodule OMS.Repo.Migrations.CreatePages do
  use Ecto.Migration

  def change do
    create table(:pages) do
      add :title, :text, null: false
      add :subtitle, :text
      add :raw_body, :text, null: false
      add :body, :text, null: false
      add :number_of_times_loaded, :integer, null: false, default: 0

      add :user_id, references(:users, on_delete: :delete_all)

      add :published_at, :utc_datetime
      timestamps(type: :utc_datetime)
    end

    create index(:pages, [:user_id])
  end
end

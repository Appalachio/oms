defmodule OMS.Content do
  @moduledoc """
  The Content context.
  """

  import Ecto.Query, warn: false
  alias OMS.Repo

  alias OMS.Content.Page
  alias OMS.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any page changes.

  The broadcasted messages match the pattern:

    * {:created, %Page{}}
    * {:updated, %Page{}}
    * {:deleted, %Page{}}

  """
  def subscribe_pages(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(OMS.PubSub, "user:#{key}:pages")
  end

  defp broadcast_page(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(OMS.PubSub, "user:#{key}:pages", message)
  end

  @doc """
  Returns the list of pages.

  ## Examples

      iex> list_pages(scope)
      [%Page{}, ...]

  """
  def list_pages(nil) do
    Repo.all(Page)
  end

  def list_pages(%Scope{} = _scope) do
    Repo.all(Page)
  end

  @doc """
  Gets a single page.

  Raises `Ecto.NoResultsError` if the Page does not exist.

  ## Examples

      iex> get_page!(scope, 123)
      %Page{}

      iex> get_page!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_page!(nil, id) do
    Repo.get_by!(Page, id: id)
  end

  def get_page!(%Scope{} = _scope, id) do
    Repo.get_by!(Page, id: id)
  end

  @doc """
  Creates a page.

  ## Examples

      iex> create_page(scope, %{field: value})
      {:ok, %Page{}}

      iex> create_page(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_page(%Scope{} = scope, attrs) do
    with {:ok, page = %Page{}} <-
           %Page{}
           |> Page.changeset(attrs, scope)
           |> Repo.insert() do
      broadcast_page(scope, {:created, page})
      {:ok, page}
    end
  end

  @doc """
  Updates a page.

  ## Examples

      iex> update_page(scope, page, %{field: new_value})
      {:ok, %Page{}}

      iex> update_page(scope, page, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_page(%Scope{} = scope, %Page{} = page, attrs) do
    true = page.user_id == scope.user.id

    with {:ok, page = %Page{}} <-
           page
           |> Page.changeset(attrs, scope)
           |> Repo.update() do
      broadcast_page(scope, {:updated, page})
      {:ok, page}
    end
  end

  @doc """
  Deletes a page.

  ## Examples

      iex> delete_page(scope, page)
      {:ok, %Page{}}

      iex> delete_page(scope, page)
      {:error, %Ecto.Changeset{}}

  """
  def delete_page(%Scope{} = scope, %Page{} = page) do
    true = page.user_id == scope.user.id

    with {:ok, page = %Page{}} <-
           Repo.delete(page) do
      broadcast_page(scope, {:deleted, page})
      {:ok, page}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking page changes.

  ## Examples

      iex> change_page(scope, page)
      %Ecto.Changeset{data: %Page{}}

  """
  def change_page(%Scope{} = scope, %Page{} = page, attrs \\ %{}) do
    true = page.user_id == scope.user.id

    Page.changeset(page, attrs, scope)
  end
end

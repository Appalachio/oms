defmodule OMSWeb.PageController do
  use OMSWeb, :controller

  alias OMS.Content
  alias OMS.Content.Page

  def index(conn, _params) do
    pages = Content.list_pages(conn.assigns.current_scope)
    render(conn, :index, pages: pages)
  end

  def new(conn, _params) do
    changeset =
      Content.change_page(conn.assigns.current_scope, %Page{
        user_id: conn.assigns.current_scope.user.id
      })

    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"page" => page_params}) do
    case Content.create_page(conn.assigns.current_scope, page_params) do
      {:ok, page} ->
        conn
        |> put_flash(:info, "Page created successfully.")
        |> redirect(to: ~p"/pages/#{page}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  def show(conn, %{"id" => id}) do
    page = Content.get_page!(conn.assigns.current_scope, id)
    render(conn, :show, page: page)
  end

  def edit(conn, %{"id" => id}) do
    page = Content.get_page!(conn.assigns.current_scope, id)
    changeset = Content.change_page(conn.assigns.current_scope, page)
    render(conn, :edit, page: page, changeset: changeset)
  end

  def update(conn, %{"id" => id, "page" => page_params}) do
    page = Content.get_page!(conn.assigns.current_scope, id)

    case Content.update_page(conn.assigns.current_scope, page, page_params) do
      {:ok, page} ->
        conn
        |> put_flash(:info, "Page updated successfully.")
        |> redirect(to: ~p"/pages/#{page}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, page: page, changeset: changeset)
    end
  end

  def delete(conn, %{"id" => id}) do
    page = Content.get_page!(conn.assigns.current_scope, id)
    {:ok, _page} = Content.delete_page(conn.assigns.current_scope, page)

    conn
    |> put_flash(:info, "Page deleted successfully.")
    |> redirect(to: ~p"/pages")
  end
end

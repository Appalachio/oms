defmodule OMSWeb.PageControllerTest do
  use OMSWeb.ConnCase

  import OMS.ContentFixtures

  @create_attrs %{
    title: "some title",
    body: "some body",
    published_at: ~U[2026-12-26 13:52:00Z],
    subtitle: "some subtitle",
    raw_body: "some raw_body",
    number_of_times_loaded: 42
  }
  @update_attrs %{
    title: "some updated title",
    body: "some updated body",
    published_at: ~U[2026-12-27 13:52:00Z],
    subtitle: "some updated subtitle",
    raw_body: "some updated raw_body",
    number_of_times_loaded: 43
  }
  @invalid_attrs %{
    title: nil,
    body: nil,
    published_at: nil,
    subtitle: nil,
    raw_body: nil,
    number_of_times_loaded: nil
  }

  setup :register_and_log_in_user

  describe "index" do
    test "lists all pages", %{conn: conn} do
      conn = get(conn, ~p"/pages")
      assert html_response(conn, 200) =~ "Listing Pages"
    end
  end

  describe "new page" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/pages/new")
      assert html_response(conn, 200) =~ "New Page"
    end
  end

  describe "create page" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/pages", page: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/pages/#{id}"

      conn = get(conn, ~p"/pages/#{id}")
      assert html_response(conn, 200) =~ "Page #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/pages", page: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Page"
    end
  end

  describe "edit page" do
    setup [:create_page]

    test "renders form for editing chosen page", %{conn: conn, page: page} do
      conn = get(conn, ~p"/pages/#{page}/edit")
      assert html_response(conn, 200) =~ "Edit Page"
    end
  end

  describe "update page" do
    setup [:create_page]

    test "redirects when data is valid", %{conn: conn, page: page} do
      conn = put(conn, ~p"/pages/#{page}", page: @update_attrs)
      assert redirected_to(conn) == ~p"/pages/#{page}"

      conn = get(conn, ~p"/pages/#{page}")
      assert html_response(conn, 200) =~ "some updated title"
    end

    test "renders errors when data is invalid", %{conn: conn, page: page} do
      conn = put(conn, ~p"/pages/#{page}", page: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Page"
    end
  end

  describe "delete page" do
    setup [:create_page]

    test "deletes chosen page", %{conn: conn, page: page} do
      conn = delete(conn, ~p"/pages/#{page}")
      assert redirected_to(conn) == ~p"/pages"

      assert_error_sent 404, fn ->
        get(conn, ~p"/pages/#{page}")
      end
    end
  end

  defp create_page(%{scope: scope}) do
    page = page_fixture(scope)

    %{page: page}
  end
end

defmodule OMS.ContentTest do
  use OMS.DataCase

  alias OMS.Content

  describe "pages" do
    alias OMS.Content.Page

    import OMS.AccountsFixtures, only: [user_scope_fixture: 0]
    import OMS.ContentFixtures

    @invalid_attrs %{
      title: nil,
      body: nil,
      published_at: nil,
      subtitle: nil,
      raw_body: nil,
      number_of_times_loaded: nil
    }

    test "list_pages/1 returns all scoped pages" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      page = page_fixture(scope)
      other_page = page_fixture(other_scope)
      assert Content.list_pages(scope) == [page]
      assert Content.list_pages(other_scope) == [other_page]
    end

    test "get_page!/2 returns the page with given id" do
      scope = user_scope_fixture()
      page = page_fixture(scope)
      other_scope = user_scope_fixture()
      assert Content.get_page!(scope, page.id) == page
      assert_raise Ecto.NoResultsError, fn -> Content.get_page!(other_scope, page.id) end
    end

    test "create_page/2 with valid data creates a page" do
      valid_attrs = %{
        title: "some title",
        body: "some body",
        published_at: ~U[2026-12-26 13:52:00Z],
        subtitle: "some subtitle",
        raw_body: "some raw_body",
        number_of_times_loaded: 42
      }

      scope = user_scope_fixture()

      assert {:ok, %Page{} = page} = Content.create_page(scope, valid_attrs)
      assert page.title == "some title"
      assert page.body == "some body"
      assert page.published_at == ~U[2026-12-26 13:52:00Z]
      assert page.subtitle == "some subtitle"
      assert page.raw_body == "some raw_body"
      assert page.number_of_times_loaded == 42
      assert page.user_id == scope.user.id
    end

    test "create_page/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Content.create_page(scope, @invalid_attrs)
    end

    test "update_page/3 with valid data updates the page" do
      scope = user_scope_fixture()
      page = page_fixture(scope)

      update_attrs = %{
        title: "some updated title",
        body: "some updated body",
        published_at: ~U[2026-12-27 13:52:00Z],
        subtitle: "some updated subtitle",
        raw_body: "some updated raw_body",
        number_of_times_loaded: 43
      }

      assert {:ok, %Page{} = page} = Content.update_page(scope, page, update_attrs)
      assert page.title == "some updated title"
      assert page.body == "some updated body"
      assert page.published_at == ~U[2026-12-27 13:52:00Z]
      assert page.subtitle == "some updated subtitle"
      assert page.raw_body == "some updated raw_body"
      assert page.number_of_times_loaded == 43
    end

    test "update_page/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      page = page_fixture(scope)

      assert_raise MatchError, fn ->
        Content.update_page(other_scope, page, %{})
      end
    end

    test "update_page/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      page = page_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Content.update_page(scope, page, @invalid_attrs)
      assert page == Content.get_page!(scope, page.id)
    end

    test "delete_page/2 deletes the page" do
      scope = user_scope_fixture()
      page = page_fixture(scope)
      assert {:ok, %Page{}} = Content.delete_page(scope, page)
      assert_raise Ecto.NoResultsError, fn -> Content.get_page!(scope, page.id) end
    end

    test "delete_page/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      page = page_fixture(scope)
      assert_raise MatchError, fn -> Content.delete_page(other_scope, page) end
    end

    test "change_page/2 returns a page changeset" do
      scope = user_scope_fixture()
      page = page_fixture(scope)
      assert %Ecto.Changeset{} = Content.change_page(scope, page)
    end
  end
end

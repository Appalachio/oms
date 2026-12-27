defmodule OMS.ContentFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `OMS.Content` context.
  """

  @doc """
  Generate a page.
  """
  def page_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        body: "some body",
        number_of_times_loaded: 42,
        published_at: ~U[2026-12-26 13:52:00Z],
        raw_body: "some raw_body",
        subtitle: "some subtitle",
        title: "some title"
      })

    {:ok, page} = OMS.Content.create_page(scope, attrs)
    page
  end
end

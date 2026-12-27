defmodule OMSWeb.PageHTML do
  use OMSWeb, :html

  embed_templates "page_html/*"

  @doc """
  Renders a page form.

  The form is defined in the template at
  page_html/page_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def page_form(assigns)
end

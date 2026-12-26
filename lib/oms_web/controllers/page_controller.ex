defmodule OMSWeb.PageController do
  use OMSWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

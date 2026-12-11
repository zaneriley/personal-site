defmodule PortfolioWeb.AdminNewPageTest do
  use PortfolioWeb.ConnCase

  # The root layout renders the footer weather as an embedded LiveView. Inside
  # the admin live_session it receives the :admin hook with no route params,
  # which used to crash every admin page with a 500.
  for path <- ["/admin/work/new", "/admin/notes/new"] do
    test "GET #{path} renders the form", %{conn: conn} do
      conn = get(conn, unquote(path))

      assert html_response(conn, 200) =~ "<form"
    end
  end
end

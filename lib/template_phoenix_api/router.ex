defmodule TemplatePhoenixAPI.Router do
  use Phoenix.Router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", TemplatePhoenixAPI do
    pipe_through :api

    get "/", StatusController, :index
    get "/healthz", StatusController, :index
  end
end

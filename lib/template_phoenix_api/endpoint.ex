defmodule TemplatePhoenixAPI.Endpoint do
  use Phoenix.Endpoint, otp_app: :template_phoenix_api

  plug TemplatePhoenixAPI.Router
end

import Config

port =
  System.get_env("PORT", "4000")
  |> String.to_integer()

config :template_phoenix_api, TemplatePhoenixAPI.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: port],
  secret_key_base: System.get_env("SECRET_KEY_BASE", String.duplicate("a", 64)),
  server: true

config :phoenix, :json_library, Jason

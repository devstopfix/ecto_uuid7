defmodule Ecto.UUIDv8.MixProject do
  use Mix.Project

  def project do
    [
      app: :ecto_uuid_v8,
      deps: deps(),
      elixir: "~> 1.16",
      start_permanent: Mix.env() == :prod,
      package: [
        licenses: ["Apache-2.0"],
        links: %{
          "Docs" => "https://hexdocs.pm/ecto_uuid_v8",
          "GitHub" => "https://github.com/devstopfix/ecto_uuid7/tree/uuid-v8",
          "PushinEU" => "https://pushin.eu/devstopfix/ecto-uuid-v8"
        }
      ],
      source_url: "https://pushin.eu/devstopfix/ecto-uuid-v8",
      version: "1.0.8"
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:ecto, "~> 3.0"}
    ]
  end
end

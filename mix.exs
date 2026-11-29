defmodule Ecto.UUIDv8.MixProject do
  use Mix.Project

  def project do
    [
      app: :ecto_uuid_v8,
      deps: deps(),
      description: "Version 8 identifiers with tags are friendlier to you and to your database when used as
primary keys",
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
      {:ecto, "~> 3.0"},
      {:ex_doc, ">= 0.0.0", only: :dev, runtime: false}
    ]
  end
end

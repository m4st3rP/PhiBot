defmodule Phibot.Application do
  use Application

  def start(_type, _args) do
    children = [
      Phibot.Consumer
    ]

    opts = [strategy: :one_for_one, name: Phibot.Supervisor]
    Supervisor.start_link(children, opts)
  end
end

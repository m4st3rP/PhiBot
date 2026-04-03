defmodule Phibot.Consumer do
  use Nostrum.Consumer

  alias Nostrum.Api

  def handle_event({:READY, _data, _ws_state}) do
    IO.puts("Bot is ready!")

    ping_command = %{
      name: "ping",
      description: "Responds with Pong!"
    }

    echo_command = %{
      name: "echo",
      description: "Repeats what you say",
      options: [
        %{
          type: 3, # STRING
          name: "message",
          description: "The message to echo",
          required: true
        }
      ]
    }

    Api.ApplicationCommand.bulk_overwrite_global_commands([ping_command, echo_command])
  end

  def handle_event({:INTERACTION_CREATE, interaction, _ws_state}) do
    case interaction.data.name do
      "ping" ->
        Api.Interaction.create_response(interaction, %{
          type: 4, # CHANNEL_MESSAGE_WITH_SOURCE
          data: %{content: "Pong!"}
        })

      "echo" ->
        [option] = interaction.data.options
        Api.Interaction.create_response(interaction, %{
          type: 4,
          data: %{content: option.value}
        })

      _ ->
        :ignore
    end
  end

  # Default event handler to avoid crashes for unhandled events
  def handle_event(_event) do
    :ok
  end
end

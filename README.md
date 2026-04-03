# PhiBot

PhiBot is the basis for a Discord Bot written in Elixir using the [Nostrum](https://github.com/Kraigie/nostrum) library.

## Setup

1. **Install Elixir:**
   Ensure you have Elixir installed on your system.

2. **Clone the Repository:**
   ```bash
   git clone <repository_url>
   cd phibot
   ```

3. **Install Dependencies:**
   ```bash
   mix deps.get
   ```

4. **Configuration:**
   The bot requires a Discord Token to connect. You must set it in your environment:
   ```bash
   export DISCORD_TOKEN="your_discord_token_here"
   ```

## Running the Bot

To start the bot in interactive mode:
```bash
iex -S mix
```

To run the bot as a standalone application:
```bash
mix run --no-halt
```

## Features

- **Slash Commands:**
  - `/ping`: Responds with "Pong!".
  - `/echo <message>`: Repeats the provided message back to you.

- **Event Logging:**
  - Logs "Bot is ready!" when it successfully connects to Discord.
  - Automatically registers slash commands upon startup.

## Customization

The core bot logic resides in `lib/phibot/consumer.ex`. You can add more slash commands by updating the `READY` event handler and their corresponding logic in the `INTERACTION_CREATE` handler.

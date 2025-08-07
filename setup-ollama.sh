#!/usr/bin/env bash
set -euo pipefail

# 1. Install Ollama
echo "Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

# 2. Persist OLLAMA_HOST in your shell profile
echo "Configuring OLLAMA_HOST..."
export OLLAMA_HOST="0.0.0.0:11434"
if ! grep -q 'export OLLAMA_HOST=' ~/.bashrc; then
  echo 'export OLLAMA_HOST="0.0.0.0:11434"' >> ~/.bashrc
fi

# 3. Install GNU screen
echo "Updating apt and installing screen..."
sudo apt update
sudo apt install -y screen

# 4. Start Ollama server inside a detached screen session
echo "Starting Ollama server in detached screen session 'llm'..."
screen -dmS llm bash -lc '
  export OLLAMA_HOST="0.0.0.0:11434"
  echo "[llm] ollama serve starting..."
  ollama serve
'

# 5. Give the server a moment to come up
sleep 5

# 6. Verify Ollama CLI is available
echo "ollama CLI:"
ollama

# 7. List current models (should be empty or default ones)
echo "Available models:"
ollama list

# 8. Pull the gpt-oss model
echo "Pulling gpt-oss model..."
ollama pull gpt-oss

# 9. Run gpt-oss in background, logging output
echo "Launching gpt-oss in background..."
nohup ollama run gpt-oss > gpt-oss.log 2>&1 &

# 10. Show running Ollama processes
echo "Ollama processes:"
ollama ps

# 11. Reminder how to attach
echo
echo "✅ Done! To connect to the 'llm' screen session and watch the server logs, run:"
echo "    screen -r llm"

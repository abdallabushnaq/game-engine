#!/bin/bash

# Start Ollama server in the background
ollama serve &

# Wait for the server to be ready
echo "Waiting for Ollama server to start..."
sleep 5

# Pull the model used by Radio.java (LLM_MODEL)
echo "Pulling dolphin-mistral model..."
ollama pull dolphin-mistral

echo "Model pulled successfully. Ollama server is ready!"

# Keep the container running
wait

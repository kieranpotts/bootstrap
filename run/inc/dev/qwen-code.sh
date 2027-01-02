#!/usr/bin/env bash

#
# Installs Qwen Code.
#
# Usage:
#   qwen --auth-type openai --model qwen3.6
#
# This skips the cloud auth screen and loads a local Ollama model - which
# must be configured in ~/.qwen/settings.json.
#
# https://qwen.ai/qwencode
#

print_step "Installing Qwen Code."

print_info "Installing/updating Qwen Code globally via mise."
mise use --global "npm:@qwen-code/qwen-code[allow_builds=true]@latest"

qwen --version

#!/bin/bash

nvim_plugins="$HOME/.config/nvim/lua/plugins"
if [ -d "$nvim_plugins" ]; then
  cp "$OMAKUB_PATH/configs/neovim/odin.lua" "$nvim_plugins/odin.lua"
  echo "Added Odin support to nvim (ols language server, treesitter). Restart nvim."
fi

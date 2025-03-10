if !has_key(plugs, 'CopilotChat.nvim') | finish | endif


lua << EOF
require("CopilotChat").setup {
  debug = true,
  show_help = "yes",
  keys = {
    { "<leader>gc", ":CopilotChat<CR>", "Open Copilot Chat" },
    { "<leader>gs", ":CopilotChatSend<CR>", "Send message to Copilot Chat" },
    { "<leader>gr", ":CopilotChatReceive<CR>", "Receive message from Copilot Chat" },
  },
  window = {
    layout = 'float',
  }
}
EOF

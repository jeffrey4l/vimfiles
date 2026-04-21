if !has_key(plugs, 'avante.nvim') | finish | endif


lua << EOF
require('avante').setup(
  {
      provider = "openrouter",
      providers = {
        openrouter = {
          __inherited_from = 'openai',
          endpoint = 'https://openrouter.ai/api/v1',
          api_key_name = 'OPENROUTER_API_KEY',
          -- model = "deepseek/deepseek-r1",
          model = "qwen/qwen3-235b-a22b",
          -- model = "google/gemini-2.5-flash-preview",
          mode = '',
          proxy = 'http://10.10.0.112:7890',
        },
      },
  }
)
EOF

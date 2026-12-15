-- Filetype associations for alternate well-known file suffixes
vim.filetype.add({
  -- Map by file extension
  extension = {
    pp = "puppet",
    puppet = "puppet",
},
  -- Map by exact filename
  -- filename = {
  --   [".zshrc"] = "zsh",
  -- },
  -- Map by Lua pattern
  -- pattern = {
  --   [".*%.env%..*"] = "sh", -- treats .env.local, .env.prod, etc. as sh
  -- },
})


require("config.maven").setup()

-- Autosave (kept from the previous config)
vim.api.nvim_create_autocmd({ "FocusLost", "InsertLeave", "TextChanged" }, {
  pattern = "*",
  callback = function()
    if vim.bo.modified and vim.bo.buftype == "" then vim.cmd "silent! write" end
  end,
})

-- Neovide: a Nerd Font so the icons render, translucent background
if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font:h11"
  vim.g.neovide_opacity = 0.85
  vim.g.neovide_normal_opacity = 0.85
end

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

  -- Zoom: Neovide has no pinch gesture, so Ctrl + two-finger scroll and Ctrl+= / Ctrl+- / Ctrl+0
  vim.g.neovide_scale_factor = 1.0
  local function zoom(factor)
    vim.g.neovide_scale_factor = factor and vim.g.neovide_scale_factor * factor or 1.0
  end
  local modes = { "n", "i", "v", "t" }
  vim.keymap.set(modes, "<C-ScrollWheelUp>", function() zoom(1.1) end, { desc = "Zoom in" })
  vim.keymap.set(modes, "<C-ScrollWheelDown>", function() zoom(1 / 1.1) end, { desc = "Zoom out" })
  vim.keymap.set(modes, "<C-=>", function() zoom(1.1) end, { desc = "Zoom in" })
  vim.keymap.set(modes, "<C-->", function() zoom(1 / 1.1) end, { desc = "Zoom out" })
  vim.keymap.set(modes, "<C-0>", function() zoom() end, { desc = "Reset zoom" })
end

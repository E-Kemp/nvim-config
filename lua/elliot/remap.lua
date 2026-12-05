vim.g.mapleader = " "

vim.keymap.set("i", "<C-Space>", function() vim.lsp.completion.get() end, { desc = "Trigger completion" })
vim.keymap.set("n", "<leader>w", function()
  vim.opt.wrap = not vim.opt.wrap:get()
  if vim.opt.wrap:get() then
    vim.notify("WRAP RAMPAGE, lines go feral (╯°□°)╯︵ ┻━┻")
  else
    vim.notify("shhh, lines flat now ┬─┬ ノ( ゜-゜ノ)")
  end
end, { desc = "Toggle wrap" })

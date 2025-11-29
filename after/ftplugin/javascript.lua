local strudel = require("strudel")


-- local normal_start function
-- 	strudel.setup({ headless = false })
-- 	strudel.launch()
-- end
--
-- local headless_start function
-- 	strudel.setup({ headless = true })
-- 	strudel.launch()
-- end


-- vim.keymap.set("n", "<C-s>l", normal_start, { desc = "Launch Strudel" })
-- vim.keymap.set("n", "<C-s>h", headless_start, { desc = "Launch Strudel" })

vim.keymap.set("n", "<C-s>l", strudel.launch, { desc = "Launch Strudel" })
vim.keymap.set("n", "<C-s>q", strudel.quit, { desc = "Quit Strudel" })
vim.keymap.set("n", "<C-s>t", strudel.toggle, { desc = "Strudel Toggle Play/Stop" })
vim.keymap.set("n", "<C-s>u", strudel.update, { desc = "Strudel Update" })
vim.keymap.set("n", "<C-s>s", strudel.stop, { desc = "Strudel Stop Playback" })
vim.keymap.set("n", "<C-s>b", strudel.set_buffer, { desc = "Strudel set current buffer" })
vim.keymap.set("n", "<C-s>x", strudel.execute, { desc = "Strudel set current buffer and update" })

require("telescope").setup()
require("telescope").load_extension("fzf")
require("telescope").load_extension("projects")

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<C-p>", function() -- Muscle memory from zed just too hard
    builtin.find_files(require("telescope.themes").get_dropdown({
        previewer = false
    }))
end)
vim.keymap.set("n", "<leader>fg", builtin.live_grep)
vim.keymap.set("n", "<leader>fb", builtin.buffers)
vim.keymap.set("n", "<leader>pp", "<cmd>Telescope projects<Cr>")

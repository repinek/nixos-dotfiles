local function enable_transparency()
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end

require("rose-pine").setup()
vim.cmd("colorscheme rose-pine")
enable_transparency()

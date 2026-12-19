require("lualine").setup {
    options = {
        theme = "auto",
        globalstatus = true,
        section_separators = "",
        component_separators = "",
    },

    sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = { "filename", "diff" },
        lualine_x = { "diagnostics", "filetype" },
        lualine_y = { "projects" },
        lualine_z = { "location" },
    },

    tabline = {
        lualine_a = {
            {
                "buffers",
                symbols = {
                    alternate_file = "",
                }
            },
        },
    }
}

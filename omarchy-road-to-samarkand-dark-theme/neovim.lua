return {
    {
        "bjarneo/aether.nvim",
        branch = "v2",
        name = "aether",
        priority = 1000,
        opts = {
            transparent = false,
            colors = {
                -- Background colors
                bg = "#121617",
                bg_dark = "#121617",
                bg_highlight = "#7b9b9d",

                -- Foreground colors
                -- fg: Object properties, builtin types, builtin variables, member access, default text
                fg = "#f4f1f1",
                -- fg_dark: Inactive elements, statusline, secondary text
                fg_dark = "#f4f1f1",
                -- comment: Line highlight, gutter elements, disabled states
                comment = "#7b9b9d",

                -- Accent colors
                -- red: Errors, diagnostics, tags, deletions, breakpoints
                red = "#d36f09",
                -- orange: Constants, numbers, current line number, git modifications
                orange = "#ff9d39",
                -- yellow: Types, classes, constructors, warnings, numbers, booleans
                yellow = "#c28c05",
                -- green: Comments, strings, success states, git additions
                green = "#169c4b",
                -- cyan: Parameters, regex, preprocessor, hints, properties
                cyan = "#169c95",
                -- blue: Functions, keywords, directories, links, info diagnostics
                blue = "#1737a5",
                -- purple: Storage keywords, special keywords, identifiers, namespaces
                purple = "#5c179c",
                -- magenta: Function declarations, exception handling, tags
                magenta = "#8b26e9",
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}

require("obsidian").setup {
    legacy_commands = false,

    picker = {
        name = "telescope.nvim",
    },

    workspaces = {
        {
            name = "personal",
            path = "~/dev/obsidian-vaults/personal",
        },
        {
            name = "work",
            path = "~/dev/obsidian-vaults/work",
        },
    },

    templates = {
        folder = "Templates",
        date_format = "%Y-%m-%d-%a",
        time_format = "%H:%M",

        customizations = {
            concept = {
                notes_subdir = "Concept",
            },

            leetcode = {
                notes_subdir = "Leetcode",
                note_id_func = function(title)
                    if title and title:match("^%d+$") then
                        return "LC_" .. title
                    end
                end,
            },
        },
    },

    note_id_func = function(title)
        if title ~= nil then
            return title
        else
            return tostring(os.time())
        end
    end,

    daily_notes = {
        enabled = true,
        folder = "Fleeting",
        template = "fleeting.md",
        alias_format = nil,
        default_tags = { "type/fleeting", "daily-note" },
    },
}

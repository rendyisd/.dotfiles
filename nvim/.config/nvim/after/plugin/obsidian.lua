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
    note_id_func = function(title)
        if title ~= nil then
            return title
        else
            return tostring(os.time())
        end
    end,
}

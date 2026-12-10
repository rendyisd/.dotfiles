local parsers = {
  "c",
  "lua",
  "rust",
  "go",
  "vim",
  "make",
  "vimdoc",
  "query",
  "markdown",
  "markdown_inline",
}

require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function(args)
    local buf = args.buf
    local ft = vim.bo[buf].filetype

    if ft == "latex" or ft == "tex" then
      return
    end

    local max_filesize = 100 * 1024
    local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
    if ok and stats and stats.size > max_filesize then
      return
    end

    if pcall(vim.treesitter.start, buf) then
      vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

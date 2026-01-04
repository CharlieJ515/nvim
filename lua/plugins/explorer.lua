-- close neovim when nvim-tree is the last window
-- https://github.com/nvim-tree/nvim-tree.lua/wiki/Auto-Close#marvinth01
vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local tree_wins = {}
    local floating_wins = {}
    local wins = vim.api.nvim_list_wins()

    -- detect if the focused window is an nvim-tree window
    local cur_win = vim.api.nvim_get_current_win()
    local cur_buf = vim.api.nvim_win_get_buf(cur_win)
    local cur_name = vim.api.nvim_buf_get_name(cur_buf)
    local cur_is_tree = cur_name:match("NvimTree_") ~= nil
    if cur_is_tree then return end;

    for _, w in ipairs(wins) do
      local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(w))
      if bufname:match("NvimTree_") ~= nil then
        table.insert(tree_wins, w)
      end
      if vim.api.nvim_win_get_config(w).relative ~= '' then
        table.insert(floating_wins, w)
      end
    end

    if 1 == #wins - #floating_wins - #tree_wins then
      for _, w in ipairs(tree_wins) do
        vim.api.nvim_win_close(w, true)
      end
    end
  end
})

-- open nvim-tree on start for directories and no name buffers
-- https://github.com/nvim-tree/nvim-tree.lua/wiki/Open-At-Startup
local function open_nvim_tree(data)
  -- buffer is a directory
  local directory = vim.fn.isdirectory(data.file) == 1
  if directory then
    vim.cmd.cd(data.file)
    require("nvim-tree.api").tree.open({
      current_window = false,
    })
    return
  end

  -- buffer is a [No Name]
  local no_name = data.file == "" and vim.bo[data.buf].buftype == ""
  if not no_name then
    return
  end

  require("nvim-tree.api").tree.open({
    find_file = real_file,
    current_window = false,
  })
end
vim.api.nvim_create_autocmd({ "VimEnter" }, { callback = open_nvim_tree })

return {
  "nvim-tree/nvim-tree.lua",
  opts = {
    hijack_directories = {
      enable = false,
      auto_open = false,
    },
    on_attach = function(bufnr)
      local api = require("nvim-tree.api")

      local function map(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, {
          buffer = bufnr,
          noremap = true,
          silent = true,
          nowait = true,
          desc = "nvim-tree: " .. desc
        })
      end

      -- map("<C-]>", api.tree.change_root_to_node, "CD")
      -- map("<C-e>", api.node.open.replace_tree_buffer, "Open: In Place")
      map("i", api.node.show_info_popup, "Info")
      -- map("r", api.fs.rename_sub, "Rename: Omit Filename")
      -- map("<C-t>", api.node.open.tab, "Open: New Tab")
      map("v", api.node.open.vertical, "Open: Vertical Split")
      -- map("<C-x>", api.node.open.horizontal, "Open: Horizontal Split")
      map("<BS>", api.node.navigate.parent_close, "Close Directory")
      map("<CR>", api.node.open.edit, "Open")
      map("<Tab>", api.node.open.preview, "Open Preview")
      -- map(">", api.node.navigate.sibling.next, "Next Sibling")
      -- map("<", api.node.navigate.sibling.prev, "Previous Sibling")
      -- map(".", api.node.run.cmd, "Run Command")
      -- map("-", api.tree.change_root_to_parent, "Up")
      map("a", api.fs.create, "Create File Or Directory")
      -- map("bd", api.marks.bulk.delete, "Delete Bookmarked")
      -- map("bt", api.marks.bulk.trash, "Trash Bookmarked")
      -- map("bmv", api.marks.bulk.move, "Move Bookmarked")
      map("b", api.tree.toggle_no_buffer_filter, "Toggle Filter: No Buffer")
      map("c", api.fs.copy.node, "Copy")
      -- map("g", api.tree.toggle_git_clean_filter, "Toggle Filter: Git Clean")
      -- map("[c", api.node.navigate.git.prev, "Prev Git")
      -- map("]c", api.node.navigate.git.next, "Next Git")
      map("d", api.fs.remove, "Delete")
      -- map("D", api.fs.trash, "Trash")
      map("E", api.tree.expand_all, "Expand All")
      -- map("e", api.fs.rename_basename, "Rename: Basename")
      -- map("]e", api.node.navigate.diagnostics.next, "Next Diagnostic")
      -- map("[e", api.node.navigate.diagnostics.prev, "Prev Diagnostic")
      -- map("F", api.live_filter.clear, "Live Filter: Clear")
      -- map("f", api.live_filter.start, "Live Filter: Start")
      map("?", api.tree.toggle_help, "Help")
      -- map("gy", api.fs.copy.absolute_path, "Copy Absolute Path")
      -- map("ge", api.fs.copy.basename, "Copy Basename")
      map("h", api.tree.toggle_hidden_filter, "Toggle Filter: Dotfiles")
      map("g", api.tree.toggle_gitignore_filter, "Toggle Filter: Git Ignore")
      -- map("J", api.node.navigate.sibling.last, "Last Sibling")
      -- map("K", api.node.navigate.sibling.first, "First Sibling")
      -- map("L", api.node.open.toggle_group_empty, "Toggle Group Empty")
      -- map("M", api.tree.toggle_no_bookmark_filter, "Toggle Filter: No Bookmark")
      -- map("m", api.marks.toggle, "Toggle Bookmark")
      -- map("o", api.node.open.edit, "Open")
      -- map("O", api.node.open.no_window_picker, "Open: No Window Picker")
      map("p", api.fs.paste, "Paste")
      map("P", api.node.navigate.parent, "Parent Directory")
      -- map("q", api.tree.close, "Close")
      map("r", api.fs.rename, "Rename")
      map("R", api.tree.reload, "Refresh")
      -- map("s", api.node.run.system, "Run System")
      -- map("S", api.tree.search_node, "Search")
      -- map("u", api.fs.rename_full, "Rename: Full Path")
      -- map("U", api.tree.toggle_custom_filter, "Toggle Filter: Hidden")
      map("C", api.tree.collapse_all, "Collapse All")
      -- map("x", api.fs.cut, "Cut")
      -- map("y", api.fs.copy.filename, "Copy Name")
      -- map("Y", api.fs.copy.relative_path, "Copy Relative Path")
      map("<2-LeftMouse>", api.node.open.edit, "Open")
      -- map("<2-RightMouse>", api.tree.change_root_to_node, "CD")
    end,
  },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
  },
}

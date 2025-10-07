return {
  "nvim-tree/nvim-tree.lua",
  opts = {
    view = {
      float = {
        enable = true,
        quit_on_focus_loss = true,
        open_win_config = function()
          local screen_w = vim.opt.columns:get()
          local screen_h = vim.opt.lines:get()
          local window_w = math.floor(screen_w * 0.5)
          local window_h = math.floor(screen_h * 0.8)
          local center_x = (screen_w - window_w) / 2
          local center_y = ((screen_h - window_h) / 2) - 1

          return {
            border = "rounded",
            relative = "editor",
            row = center_y,
            col = center_x,
            width = window_w,
            height = window_h,
          }
        end,
      },
      width = function()
        return math.floor(vim.opt.columns:get() * 0.5)
      end,
    },
    renderer = {
      highlight_opened_files = "all",
    },
  },
}

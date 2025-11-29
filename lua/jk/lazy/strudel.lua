return {
  "gruvw/strudel.nvim",
  cmd = "StrudelLaunch",
  build = "npm install",
  config = function()
    require("strudel").setup({
	  ui = {
		maximise_menu_panel = true,
		hide_menu_panel = true,
		hide_top_bar = true,
		hide_code_editor = false,
		hide_error_display = false,
	  },
	  start_on_launch = true,
	  update_on_save = true,
	  sync_cursor = true,
	  -- Report evaluation errors from Strudel as Neovim notifications
	  -- (optional, default: true)
	  report_eval_errors = true,
	  -- custom_css_file = "/path/to/your/custom.css",
	  headless = false,
	  -- browser_data_dir = "~/.cache/strudel-nvim/",
	  browser_exec_path = "/Applications/Google Chrome.app",
	})
  end,
}

require("coq_3p") {
  -- { src = "copilot", short_name = "COP" },
  -- { src = "codeium", short_name = "COD" },
}

vim.g.coq_settings = {
  auto_start = true,
  limits = {
	  completion_auto_timeout = 0.5,
  },
  clients = {
	  lsp = {
		  resolve_timeout = 0.5,
	  },
  },
  -- match = {
  --     max_results = 35,
  -- },
}

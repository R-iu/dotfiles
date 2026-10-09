return {
	{
		"jmbuhr/otter.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		ft = "html",
		opts = {},
		config = function(_, opts)
			local otter = require("otter")
			otter.setup(opts)

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "html",
				callback = function()
					otter.activate({ "javascript" })
				end,
			})

			-- Activate for the HTML file that loaded this plugin.
			if vim.bo.filetype == "html" then
				otter.activate({ "javascript" })
			end
		end,
	},
}

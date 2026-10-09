return {
	"yuukiflow/Arduino-Nvim",
	lazy = true,
	ft = "arduino",
	dependencies = {
		{ "nvim-telescope/telescope.nvim", lazy = true },
		"neovim/nvim-lspconfig",
	},
	opts = {},
	init = function(plugin)
		local group = vim.api.nvim_create_augroup("ArduinoProjectDetection", { clear = true })
		local scan

		local function detect_project()
			if scan then
				scan:kill(15)
				scan = nil
			end
			if plugin._.loaded then
				return
			end

			local cwd = vim.fn.getcwd()
			-- Search asynchronously so large folders do not block the start page.
			-- Include ignored sketches, but never scan Git's internal files.
			scan = vim.system({
				"rg",
				"--files",
				"--hidden",
				"--no-ignore",
				"--glob",
				"!.git",
				"--glob",
				"*.ino",
				"--",
				cwd,
			}, { text = true }, function(result)
				vim.schedule(function()
					if not plugin._.loaded and vim.fn.getcwd() == cwd and result.code == 0 and result.stdout ~= "" then
						require("lazy").load({ plugins = { plugin.name } })
					end
				end)
			end)
		end

		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "VeryLazy",
			once = true,
			callback = detect_project,
		})
		vim.api.nvim_create_autocmd("DirChanged", {
			group = group,
			callback = detect_project,
		})
	end,
}

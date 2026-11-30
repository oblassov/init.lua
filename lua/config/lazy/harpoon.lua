return {
	-- Harpoon 2: Quick file pinning and home-row buffer navigation, loaded on the first Harpoon keymap
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	keys = {
		-- List management
		{
			"<leader>H",
			function()
				require("harpoon"):list():prepend()
			end,
			desc = "Harpoon: prepend file to list",
		},
		{
			"<leader>h",
			function()
				require("harpoon"):list():add()
			end,
			desc = "Harpoon: append file to list",
		},
		{
			"<C-h>",
			function()
				local harpoon = require("harpoon")
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end,
			desc = "Harpoon: toggle quick menu",
		},

		-- Direct slot navigation (slots 1-6)
		{
			"<leader>1",
			function()
				require("harpoon"):list():select(1)
			end,
			desc = "Harpoon: jump to slot 1",
		},
		{
			"<leader>2",
			function()
				require("harpoon"):list():select(2)
			end,
			desc = "Harpoon: jump to slot 2",
		},
		{
			"<leader>3",
			function()
				require("harpoon"):list():select(3)
			end,
			desc = "Harpoon: jump to slot 3",
		},
		{
			"<leader>4",
			function()
				require("harpoon"):list():select(4)
			end,
			desc = "Harpoon: jump to slot 4",
		},
		{
			"<leader>5",
			function()
				require("harpoon"):list():select(5)
			end,
			desc = "Harpoon: jump to slot 5",
		},
		{
			"<leader>6",
			function()
				require("harpoon"):list():select(6)
			end,
			desc = "Harpoon: jump to slot 6",
		},

		-- Replace slot with current buffer (slots 1-6)
		{
			"<leader><C-1>",
			function()
				require("harpoon"):list():replace_at(1)
			end,
			desc = "Harpoon: replace slot 1 with current file",
		},
		{
			"<leader><C-2>",
			function()
				require("harpoon"):list():replace_at(2)
			end,
			desc = "Harpoon: replace slot 2 with current file",
		},
		{
			"<leader><C-3>",
			function()
				require("harpoon"):list():replace_at(3)
			end,
			desc = "Harpoon: replace slot 3 with current file",
		},
		{
			"<leader><C-4>",
			function()
				require("harpoon"):list():replace_at(4)
			end,
			desc = "Harpoon: replace slot 4 with current file",
		},
		{
			"<leader><C-5>",
			function()
				require("harpoon"):list():replace_at(5)
			end,
			desc = "Harpoon: replace slot 5 with current file",
		},
		{
			"<leader><C-6>",
			function()
				require("harpoon"):list():replace_at(6)
			end,
			desc = "Harpoon: replace slot 6 with current file",
		},
	},
	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
	-- harpoon:setup() is a method call, so lazy's `opts` (which calls setup(opts)) can't replace it
	config = function()
		require("harpoon"):setup()
	end,
}

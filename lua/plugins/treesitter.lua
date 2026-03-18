return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    -- lazy = false is fine, but usually Treesitter loads fast enough 
    -- that you don't need to force it unless highlighting flickers on start.
    lazy = false, 
    config = function()
        -- Use pcall (protected call) to see if the module is actually available
        local status_ok, configs = pcall(require, "nvim-treesitter.configs")
        if not status_ok then
            return
        end

        configs.setup({    
	    ensure_installed = {
  		"c", "lua", "python", "cpp", "rust", "bash",
  		"css", "html", "javascript", "latex",
  		"scss", "svelte", "tsx", "typst", "vue"
	    },
            sync_install = true,
            auto_install = true,
            highlight = { enable = true },
            indent = { enable = true },
        })
    end,
}

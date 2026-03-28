return {
  {
    "nickjvandyke/opencode.nvim",
    version = "*",
    cmd = { "Opencode" },
    keys = {
      {
        "<leader>ot",
        function()
          require("opencode").toggle()
        end,
        desc = "Toggle opencode",
      },
      {
        "<leader>oa",
        function()
          require("opencode").ask("@this: ", { submit = true })
        end,
        mode = { "n", "x" },
        desc = "Ask opencode",
      },
      {
        "<leader>oe",
        function()
          require("opencode").select()
        end,
        mode = { "n", "x" },
        desc = "Opencode Actions",
      },
      {
        "<leader>ou",
        function()
          require("opencode").command("session.half.page.up")
        end,
        desc = "Opencode Scroll Up",
      },
      {
        "<leader>od",
        function()
          require("opencode").command("session.half.page.down")
        end,
        desc = "Opencode Scroll Down",
      },
    },
    dependencies = {
      {
        "folke/snacks.nvim",
        optional = true,
        opts = function(_, opts)
          opts.input = opts.input or {}
          opts.picker = opts.picker or {}
          opts.picker.actions = opts.picker.actions or {}
          opts.picker.actions.opencode_send = function(...)
            return require("opencode").snacks_picker_send(...)
          end
          opts.picker.win = opts.picker.win or {}
          opts.picker.win.input = opts.picker.win.input or {}
          opts.picker.win.input.keys = opts.picker.win.input.keys or {}
          opts.picker.win.input.keys["<a-a>"] = { "opencode_send", mode = { "n", "i" } }
        end,
      },
    },
    init = function()
      vim.g.opencode_opts = vim.g.opencode_opts or {}
      vim.o.autoread = true
    end,
  },
}

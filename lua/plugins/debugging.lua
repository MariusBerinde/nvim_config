

local M = {}

function M.setup()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup({})

    require("mason-nvim-dap").setup({
        ensure_installed = {
            "codelldb",
            "python",
        },
        automatic_installation = true,
    })

    dap.listeners.after.event_initialized["dapui_config"] =
        function()
            dapui.open()
        end

    dap.listeners.before.event_terminated["dapui_config"] =
        function()
            dapui.close()
        end

    dap.listeners.before.event_exited["dapui_config"] =
        function()
            dapui.close()
        end
    dap.adapters.python = {
        type = "executable",
        command = "python",
        args = { "-m", "debugpy.adapter" },
    }

    dap.configurations.python = {
        {
            type = "python",
            request = "launch",
            name = "Avvia file Python",
            program = "${file}",
            pythonPath = function()
                return "python"
            end,
        },
    }

    vim.keymap.set("n", "<F5>", dap.continue,
        { desc = "Debug: continua" })

    vim.keymap.set("n", "<F10>", dap.step_over,
        { desc = "Debug: step over" })

    vim.keymap.set("n", "<F11>", dap.step_into,
        { desc = "Debug: step into" })

    vim.keymap.set("n", "<F12>", dap.step_out,
        { desc = "Debug: step out" })

    vim.keymap.set("n", "<leader>bb", dap.toggle_breakpoint,
        { desc = "Debug: breakpoint" })

    vim.keymap.set("n", "<leader>du", dapui.toggle,
        { desc = "Debug: mostra/nascondi UI" })
end

return M

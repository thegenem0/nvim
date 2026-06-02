return {
    'mfussenegger/nvim-dap',
    dependencies = {
        'rcarriga/nvim-dap-ui',
        "nvim-neotest/nvim-nio",
        'williamboman/mason.nvim',
        'jay-babu/mason-nvim-dap.nvim',
        'leoluz/nvim-dap-go',
    },
    keys = {
        { '<F5>', function() require('dap').continue() end, desc = 'Debug: Start/Continue' },
        { '<F1>', function() require('dap').step_into() end, desc = 'Debug: Step Into' },
        { '<F2>', function() require('dap').step_over() end, desc = 'Debug: Step Over' },
        { '<F3>', function() require('dap').step_out() end, desc = 'Debug: Step Out' },
        { '<leader>tb', function() require('dap').toggle_breakpoint() end, desc = 'Debug: Toggle Breakpoint' },
        { '<leader>TB', function() require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, desc = 'Debug: Set Breakpoint' },
        { '<F7>', function() require('dapui').toggle() end, desc = 'Debug: See last session result.' },
    },
    config = function()
        local dap = require 'dap'
        local dapui = require 'dapui'
        local dapgo = require 'dap-go'

        require('mason-nvim-dap').setup {
            automatic_setup = true,
            handlers = {},
            ensure_installed = {
                'delve',
            }
        }

        dapui.setup {
            icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
            controls = {
                icons = {
                    pause = '⏸',
                    play = '▶',
                    step_into = '⏎',
                    step_over = '⏭',
                    step_out = '⏮',
                    step_back = 'b',
                    run_last = '▶▶',
                    terminate = '⏹',
                    disconnect = '⏏',
                },
            },
        }

        dap.listeners.before.attach.dapui_config = function()
            dapui.open()
        end
        dap.listeners.before.launch.dapui_config = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated.dapui_config = function()
            dapui.close()
        end
        dap.listeners.before.event_exited.dapui_config = function()
            dapui.close()
        end

        -- Install golang specific config
        dapgo.setup({
            dap_configurations = {
                {
                    type = "go",
                    name = "Debug",
                    request = "launch",
                    program = "${file}",
                },
                {
                    type = "go",
                    name = "Debug (Flags & args)",
                    request = "launch",
                    program = "${file}",
                    args = dapgo.get_arguments,
                    buildFlags = dapgo.get_build_flags,
                },
                {
                    type = "go",
                    name = "Attach remote",
                    mode = "remote",
                    request = "attach",
                }
            }
        })
    end,
}

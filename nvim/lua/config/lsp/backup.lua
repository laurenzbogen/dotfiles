local vue_language_server_path =
'/Users/laurenzbogen/.nvm/versions/node/v22.22.2/lib/node_modules/@vue/typescript-plugin'

vim.lsp.config('vue_ls', {
    init_options = {
        typescript = {
            tsdk = '/Users/laurenzbogen/.nvm/versions/node/v22.22.2/lib/node_modules/typescript/lib'
        },
    },
})

vim.lsp.config('vtsls', {
    settings = {
        vtsls = {
            tsserver = {
                globalPlugins = {
                    {
                        name = '@vue/typescript-plugin',
                        location = vue_language_server_path,
                        languages = { 'vue' },
                        configNamespace = 'typescript',
                        enableForWorkspaceTypeScriptVersions = true,
                    },
                },
            },
        },
    },
    filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' }, -- 'vue' added back
    handlers = {
        -- Suppress all diagnostics from vtsls on .vue files
        ['textDocument/publishDiagnostics'] = function(err, result, ctx, config)
            if result and result.uri and result.uri:match('%.vue$') then
                return
            end
            vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx, config)
        end,
    },
})

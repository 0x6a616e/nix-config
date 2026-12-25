{ inputs, self, ... }: {
    perSystem = { pkgs, ... }: {
        packages.neovim = self.neovimWrapper pkgs;
    };
    flake = {
        overlays.neovim = _final: prev: {
            neovim = self.neovimWrapper prev;
        };
        neovimWrapper = pkgs: (inputs.nvf.lib.neovimConfiguration {
            inherit pkgs;
            modules = [
                (self.neovimSettings { inherit (pkgs) lib; })
            ];
        }).neovim;
        neovimSettings = { lib }: {
            vim = {
                autocmds = [
                    {
                        event = [ "TextYankPost" ];
                        pattern = [ "*" ];
                        callback = lib.generators.mkLuaInline ''
                            function()
                                vim.highlight.on_yank()
                            end
                        '';
                    }
                ];
                autocomplete.blink-cmp.enable = true;
                binds.whichKey.enable = true;
                git.gitsigns = {
                    enable = true;
                    setupOpts = {
                        current_line_blame = true;
                        current_line_blame_opts = {
                            delay = 0;
                            virt_text = false;
                        };
                        signs = {
                            add.text = "+";
                            change.text = "~";
                            changedelete.text = "~";
                            delete.text = "_";
                            topdelete.text = "‾";
                        };
                    };
                };
                globals = {
                    mapleader = " ";
                    maplocalleader = " ";
                };
                keymaps = [
                    {
                        mode = [ "n" "v" ];
                        key = "<Space>";
                        action = "<Nop>";
                        silent = true;
                    }
                    {
                        mode = "v";
                        key = "J";
                        action = ":m '>+1<CR>gv=gv";
                    }
                    {
                        mode = "v";
                        key = "K";
                        action = ":m '<-2<CR>gv=gv";
                    }
                    {
                        mode = "n";
                        key = "J";
                        action = "mzJ`z";
                    }
                    {
                        mode = "n";
                        key = "<C-d>";
                        action = "<C-d>zz";
                    }
                    {
                        mode = "n";
                        key = "<C-u>";
                        action = "<C-u>zz";
                    }
                    {
                        mode = "n";
                        key = "n";
                        action = "nzzzv";
                    }
                    {
                        mode = "n";
                        key = "N";
                        action = "Nzzzv";
                    }
                    {
                        mode = "v";
                        key = "<leader>y";
                        action = "\"+y";
                    }
                    {
                        mode = "n";
                        key = "k";
                        action = "v:count == 0 ? 'gk' : 'k'";
                        expr = true;
                        silent = true;
                    }
                    {
                        mode = "n";
                        key = "j";
                        action = "v:count == 0 ? 'gj' : 'j'";
                        expr = true;
                        silent = true;
                    }
                    {
                        mode = "n";
                        key = "<leader>q";
                        action = "vim.diagnostic.setloclist";
                        lua = true;
                    }
                    {
                        mode = "n";
                        key = "<leader>rn";
                        action = "vim.lsp.buf.rename";
                        lua = true;
                    }
                    {
                        mode = "n";
                        key = "K";
                        action = "vim.lsp.buf.hover";
                        lua = true;
                    }
                    {
                        mode = "n";
                        key = "<leader>-";
                        action = ":Oil<CR>";
                    }
                    {
                        mode = "n";
                        key = "<leader>u";
                        action = "vim.cmd.UndotreeToggle";
                        lua = true;
                    }
                    {
                        mode = "t";
                        key = "<esc><esc>";
                        action = "<C-\\><C-n>";
                    }
                ];
                languages = {
                    enableExtraDiagnostics = true;
                    enableFormat = true;
                    enableTreesitter = true;
                    bash.enable = true;
                    clang.enable = true;
                    go.enable = true;
                    java.enable = true;
                    markdown = {
                        enable = true;
                        extensions.markview-nvim.enable = true;
                    };
                    nix.enable = true;
                    python.enable = true;
                    rust.enable = true;
                    tex.enable = true;
                };
                lsp = {
                    enable = true;
                    lspconfig.enable = true;
                };
                options = {
                    breakindent = true;
                    completeopt = "menuone,noselect";
                    conceallevel = 2;
                    expandtab = true;
                    foldlevel = 99;
                    foldlevelstart = 99;
                    formatoptions = "ro/";
                    hlsearch = false;
                    ignorecase = true;
                    incsearch = true;
                    number = true;
                    relativenumber = true;
                    scrolloff = 8;
                    shiftwidth = 4;
                    signcolumn = "yes";
                    smartcase = true;
                    smartindent = true;
                    softtabstop = 4;
                    tabstop = 4;
                    termguicolors = true;
                    undofile = true;
                    wrap = false;
                };
                statusline.lualine = {
                    enable = true;
                    setupOpts.sections.lualine_c = [
                        {
                            _type = "lua-inline";
                            expr = ''
                                function()
                                    local blame = vim.b.gitsigns_blame_line
                                    if blame == nil or blame == "" then
                                        return ""
                                    end
                                    return blame
                                end
                            '';
                        }
                    ];
                };
                telescope = {
                    enable = true;
                    mappings = {
                        findFiles = "<leader>ff";
                        liveGrep = "<leader>fg";
                    };
                };
                theme = {
                    enable = true;
                    name = "catppuccin";
                    style = "mocha";
                };
                treesitter = {
                    enable = true;
                    context.enable = true;
                    fold = true;
                };
                ui.smartcolumn = {
                    enable = true;
                    setupOpts = {
                        colorcolumn = "80";
                        scope = "line";
                    };
                };
                utility = {
                    oil-nvim = {
                        enable = true;
                        gitStatus.enable = true;
                        setupOpts.view_options.show_hidden = true;
                    };
                    undotree.enable = true;
                };
                viAlias = true;
                vimAlias = true;
                visuals.nvim-web-devicons.enable = true;
            };
        };
    };
}

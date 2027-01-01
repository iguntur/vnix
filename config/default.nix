{ config, lib, pkgs, ... }:
{
  imports = [
    ./core
    ./coding
    ./editor
    ./sdk
    ./ui
    ./extra
    ./terminal
  ];

  editorconfig.enable = true;
  luaLoader.enable = true;

  performance = {
    # byteCompileLua.enable = true;
    # combinePlugins = {
    #   enable = true;
    #   standalonePlugins = [
    #   ];
    # };
  };

  plugins = {
    mini = {
      enable = true;
      # modules = { };
    };

    snacks = {
      enable = true;
    };

    snacks.settings = {
      bigfile = {
        enabled = true;
      };
      # quickfile = {
      #   enabled = false;
      # };
      # statuscolumn = {
      #   enabled = false;
      # };
      words = {
        debounce = 100;
        enabled = true;
      };
      input = {
        enabled = true;
      };
      picker = {
        enabled = true;
        ui_select = true; # replace `vim.ui.select` with the snacks picker
      };
    };
  };

  autoCmd = [
    {
      event = [ "User" ];
      callback.__raw = ''
        function()
          -- Override print to use snacks for `:=` command
          vim.print = function(...)
            Snacks.debug.inspect(...)
          end
        end
      '';
    }
  ];

  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      name = "flipflop";
      src = pkgs.fetchFromGitHub {
        owner = "iguntur";
        repo = "flipflop.nvim";
        rev = "f924739d0fdb9a81d740bc4b6fe23a9ab13ed753";
        hash = "sha256-65igyZubm53o9bYNC+WEX4bS9BlyDHbeO0LACa/pHL8=";
      };
    })
  ]
  ++ lib.optionals config.plugins.vim-dadbod.enable [
    (pkgs.vimUtils.buildVimPlugin {
      name = "dadbod-simple-exec";
      src = ./vnix-plugins/dadbod-simple-exec;
      dependencies = with pkgs.vimPlugins; [
        # nvim-treesitter
      ];
    })
  ]
  ++ lib.optionals config.plugins.lsp.servers.sqls.enable [
    (pkgs.vimUtils.buildVimPlugin {
      name = "sqls-simple-exec";
      src = ./vnix-plugins/sqls-simple-exec;
      dependencies = with pkgs.vimPlugins; [
        nvim-treesitter
      ];
    })
  ];

  extraConfigLua = ''
    do
      local flipflop = require("flipflop")

      flipflop.setup({
        groups = {
          { "forward", "backward" },
          { "front", "back" },
          { "frontend", "backend" },
          { "pass", "fail" },
          { "start", "end" },
          { "success", "error" },
          { "play", "stop", "pause" },
        }
      })

      vim.keymap.set("n", "<M-b>", flipflop.next, {
        expr = true, silent = true, desc = "Cycle word forward",
      })

      vim.keymap.set("n", "<M-B>", flipflop.prev, {
        expr = true, silent = true, desc = "Cycle word backward",
      })
    end
  '';
}

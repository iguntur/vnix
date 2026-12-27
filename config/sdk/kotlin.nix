{ config, lib, pkgs, ... }:
{
  plugins = {
    lsp.servers = {
      kotlin_language_server = {
        enable = true;
        extraOptions = {
          init_options = {
            # Simpan cache di stdpath("cache") agar startup lebih cepat & tidak mengotori $HOME
            storagePath.__raw = ''vim.fn.stdpath("cache") .. "/kotlin_language_server"'';
          };
        };
      };
    };

    conform-nvim.settings.formatters_by_ft = {
      kotlin = [
        "ktfmt"
        # "ktlint"
      ];
    };
  };

  extraPackages = with pkgs; [
    ktfmt # Reformats Kotlin source code to comply with the common community standard
    # ktlint
  ];
}

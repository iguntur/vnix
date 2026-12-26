{ lib, pkgs, ... }:
{
  plugins = {
    lsp.servers.svelte = {
      enable = true;
    };

    conform-nvim.settings.formatters_by_ft = {
      svelte = [
        "oxfmt"
        "rustywind"
      ];
    };
  };

  # extraPackages = with pkgs; [
  # ];
}

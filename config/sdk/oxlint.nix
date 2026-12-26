{ lib, pkgs, ... }:
{
  plugins = {
    lsp.servers.oxlint = {
      enable = true;
    };
  };
}

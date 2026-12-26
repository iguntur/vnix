{ lib, pkgs, ... }:
{
  plugins = {
    # oxfmt dijalankan via conform-nvim (bukan lsp.servers.oxfmt)
    # agar tetap sinkron dengan format_on_save, fallback biome-check,
    # chaining formatter (mis. rustywind di svelte), dan tidak bentrok
    # dengan LSP formatter lain (typescript-tools/ts_ls, jsonls, svelte, dll).
  };

  extraPackages = with pkgs; [
    oxfmt # High-performance formatter for the JavaScript ecosystem
  ];
}

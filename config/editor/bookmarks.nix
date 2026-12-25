{ config, pkgs, ... }:
{
  plugins = {
    marks = {
      enable = true;
      settings.mappings = {
        next = "<M-m>"; # (Alt-m) Goes to next mark in buffer.
        prev = "<M-M>"; # (Alt-M) Goes to previous mark in buffer.
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<localleader>mq";
      action = "<cmd>MarksQFListAll<cr>";
      options = {
        silent = true;
        desc = "Book[m]arks [q]uickfixlist [a]ll";
      };
    }
  ];
}

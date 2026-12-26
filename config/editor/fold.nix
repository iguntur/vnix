{ ... }:
{
  opts = {
    foldlevel = 99;
    foldlevelstart = 99;
    # foldenable = true;
    # foldcolumn = "1";
    # fillchars = {
    #   foldopen = "";
    #   foldclose = "";
    #   fold = " ";
    #   foldsep = " ";
    #   diff = "╱";
    #   eob = " ";
    # };
  };

  # folding
  plugins.origami = {
    enable = true;
    # settings = { };
  };

  # plugins.nvim-ufo = {
  #   # enable = true;
  #   settings = {
  #     # open_fold_hl_timeout = 150;
  #     # close_fold_kinds_for_ft = { };
  #     provider_selector = # lua
  #       ''
  #         function(bufnr, filetype, buftype)
  #           return {
  #             "lsp",
  #             "treesitter",
  #             "indent",
  #           }
  #         end
  #       '';
  #   };
  # };
}

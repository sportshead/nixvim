{ lib, ... }:
{
  plugins.blink-cmp = {
    enable = true;
    settings = {
      keymap = {
        preset = "super-tab";

        "<C-h>" = [
          "show_signature"
          "hide_signature"
          "fallback"
        ];
        "<C-k>" = [ "fallback" ];
      };

      signature.enabled = true;

      completion = {
        documentation.auto_show = true;
        list.selection.auto_insert = false;
      };

      sources = {
        default = [
          "lsp"
          "buffer"
          "snippets"
          "path"
        ];
      };

      fuzzy.sorts = [
        (lib.nixvim.mkRaw ''
          function(a, b)
            if (a.client_name == nil or b.client_name == nil) or (a.client_name == b.client_name) then
              return
            end
            return b.client_name == 'emmet_language_server'
          end
        '')

        "score"
        "sort_text"
      ];
    };
  };

  extraConfigLua = ''
    -- https://github.com/LazyVim/LazyVim/commit/15c81fdbb839f0c657fe4c077114475e82f423fe
    Snacks.util.on_key("<esc>", function()
      if vim.snippet then
        vim.snippet.stop()
      end
    end)
  '';
}

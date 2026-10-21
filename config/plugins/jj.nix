{ pkgs, lib, ... }:
let
  upstream = pkgs.vimPlugins.jj-nvim;
in
{
  plugins.jj = {
    enable = true;

    package =
      lib.warnIf (lib.versionOlder "0.7.1" upstream.version)
        "jj.nvim: nixpkgs has ${upstream.version} (> 0.7.1), consider dropping the sportshead:push-lplrqwpsxwnr fork"
        (
          upstream.overrideAttrs {
            src = pkgs.fetchFromGitHub {
              owner = "sportshead";
              repo = "jj.nvim";
              # push-lplrqwpsxwnr
              rev = "00b1c9dafb123664ca4dad880ad3e64d1eef6de5";
              hash = "sha256-p5Xbdu33Xra6wgHj/XE1v0OHpd1WCd/Ye0eAe+NLHBI=";
            };
          }
        );

    settings = {
      picker.snacks = { };

      terminal.window.type = "vsplit";
    };
  };
}

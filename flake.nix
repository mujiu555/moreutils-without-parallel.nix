{
  description = "moreutils without paralled";
  inputs = {
    nixpkgs.url = "https://mirrors.ustc.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.xz";
  };
  outputs =
    input@{ self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;

        overlays = [
          (final: prev: {
            moreutils = prev.moreutils.overrideAttrs (old: {
              postInstall = (old.postInstall or "") + ''
                echo 'remove parallel'
                rm -f $out/bin/parallel || true
              '';
            });
          })
        ];
      };
    in
    {
      packages."${system}" = {
        mmoreutilsWithoutParallel = pkgs.moreutils;
      };
    };
}

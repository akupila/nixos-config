{ user, pkgs, lib, ... }:

{
  environment.variables = {
    GOPRIVATE = "github.com/iceye-ltd";
  };

  home-manager = {
    users.${user} = {
      home = {
        packages = with pkgs; [
          awscli2
          (callPackage ../pkgs/cloudsmith-cli.nix { })
          delta
          envsubst
          ffmpeg
          fluxcd
          gnutls
          granted
          k9s
          kubectl
          kubectx
          kubernetes-helm
          packer
          s5cmd
          sops
          terraform
          terraform-ls
          uv
          vault
        ];

        # Token lives in ~/.cargo/credentials.toml (not in the Nix store).
        file.".cargo/config.toml".text = ''
          [registries.cloudsmith]
          index = "sparse+https://cargo.dev.dl.iceye.com/"
          credential-provider = "cargo:token"
        '';
      };

      programs = {
        git = {
          settings = {
            user.email = lib.mkForce "antti.kupila@iceye.com";
          };
        };
        jujutsu = {
          settings = {
            user.email = lib.mkForce "antti.kupila@iceye.com";
          };
        };
        zsh = {
          shellAliases = {
            k = "kubectl";
          };
        };
      };
    };
  };
}

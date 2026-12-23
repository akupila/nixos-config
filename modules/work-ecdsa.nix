{ user, lib, ... }:

# Sign with the ECDSA key; only for hosts that have ~/.ssh/id_ecdsa.
let
  key = lib.mkForce "~/.ssh/id_ecdsa.pub";
in
{
  home-manager.users.${user}.programs = {
    git.settings.user.signingkey = key;
    jujutsu.settings.signing.key = key;
  };
}

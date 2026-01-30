{ lib, config, pkgs, ... }:

let
  cfg = config.main-user;
in
{

  config = {
    # Actual content
    zramSwap.enable = true;
    services.earlyoom.enable = true;
  }

}
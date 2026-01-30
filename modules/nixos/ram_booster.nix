{ lib, config, pkgs, ... }:

let
  cfg = config.main-user;
in
{
  options = {
    ram_booster.enable = lib.mkEnableOption "enable user module";
  };

  config = lib.mkIf cfg.enable  {
    # Actual content
    zramSwap.enable = true;
    services.earlyoom.enable = true;
  };
}
{
  lib,
  config,
  pkgs,
  ...
}:

let
in
{
  # Actual content
  zramSwap.enable = true;
  services.earlyoom.enable = true;
}

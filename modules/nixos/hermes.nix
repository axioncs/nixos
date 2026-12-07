{ config, inputs, ... }:

{
  imports = [ inputs.hermes.nixosModules.default ];

  programs.hermes-agent = {
    enable = true;
    user = config.axioncs.username;
    gateway.enable = true;
    desktop.enable = true;
  };
}

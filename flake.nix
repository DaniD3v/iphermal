{
  description = "Way simpler ephemeral root directories for NixOS";

  inputs.preservation.url = "github:DaniD3v/preservation/mount-unit-config";

  outputs =
    { preservation, ... }:
    {
      nixosModules.default = {
        imports = [
          preservation.nixosModules.default
          ./module.nix
        ];
      };
    };
}

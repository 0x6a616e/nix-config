{ inputs, self, ... }: {
    flake.nixosConfigurations = {
        desktop = inputs.nixpkgs.lib.nixosSystem {
            modules = [ self.nixosModules.desktopConfiguration ];
        };
        laptop = inputs.nixpkgs.lib.nixosSystem {
            modules = [ self.nixosModules.laptopConfiguration ];
        };
    };
    systems = [
        "x86_64-linux"
    ];
}

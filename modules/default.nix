{ inputs, self, ... }: {
    flake.nixosConfigurations = {
        desktop = inputs.nixpkgs.lib.nixosSystem {
            modules = [ self.nixosModules.desktopConfiguration ];
        };
        laptop = inputs.nixpkgs.lib.nixosSystem {
            modules = [ self.nixosModules.laptopConfiguration ];
        };
        server = inputs.nixpkgs.lib.nixosSystem {
            modules = [ self.nixosModules.serverConfiguration ];
        };
    };
    perSystem = { pkgs, ... }: {
        packages.all-hosts = pkgs.linkFarm "all-hosts" [
            {
                name = "desktop";
                path = self.nixosConfigurations.desktop.config.system.build.toplevel;
            }
            {
                name = "laptop";
                path = self.nixosConfigurations.laptop.config.system.build.toplevel;
            }
            {
                name = "server";
                path = self.nixosConfigurations.server.config.system.build.toplevel;
            }
        ];
    };
    systems = [
        "x86_64-linux"
    ];
}

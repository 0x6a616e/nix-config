{ inputs, self, ... }: {
    flake = {
        overlays.alacritty = _final: prev: {
            alacritty = self.alacrittyWrapper prev;
        };
        alacrittyWrapper = pkgs: inputs.wrappers.lib.wrapPackage ({ config, lib, ... }: let
            tomlFormat = pkgs.formats.toml { };
        in {
            options = {
                settings = lib.mkOption { inherit (tomlFormat) type; };
            };
            config = {
                inherit pkgs;
                package = pkgs.alacritty;
                constructFiles = {
                    generatedConfig = {
                        relPath = "config.toml";
                        content = let
                            configFile = tomlFormat.generate "" config.settings;
                        in builtins.readFile configFile;
                    };
                };
                flags."--config-file" = config.constructFiles.generatedConfig.path;
                settings = {
                    general.import = [
                        ./catppuccin-mocha.toml
                    ];
                    window = {
                        padding = {
                            x = 10;
                            y = 10;
                        };
                    };
                };
            };
        });
    };
}

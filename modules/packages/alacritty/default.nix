{ inputs, ... }: let
    tomlFormat = pkgs: pkgs.formats.toml { };
    alacrittySettings = {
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
    alacrittyWrapper = pkgs: inputs.wrappers.lib.wrapPackage ({ config, ... }: {
        constructFiles = {
            generatedConfig = {
                relPath = "config.toml";
                content = let
                    configFile = (tomlFormat pkgs).generate "" alacrittySettings;
                in builtins.readFile configFile;
            };
        };
        inherit pkgs;
        package = pkgs.alacritty;
        flags."--config-file" = config.constructFiles.generatedConfig.path;
    });
in {
    flake.overlays.alacritty = _final: prev: {
        alacritty = alacrittyWrapper prev;
    };
}

{ inputs, ... }: {
    perSystem = { config, pkgs, ... }: {
        overlayAttrs = {
            inherit (config.packages) kitty;
        };
        packages.kitty = inputs.wrappers.lib.wrapPackage ({ config, ... }: {
            inherit pkgs;
            package = pkgs.kitty;
            constructFiles = {
                themeFile = {
                    relPath = "mocha.conf";
                    content = builtins.readFile ./mocha.conf;
                };
                configFile = {
                    relPath = "kitty.conf";
                    content = ''
                        include ${config.constructFiles.themeFile.path}
                        window_padding_width 5
                    '';
                };
            };
            flags."-c" = config.constructFiles.configFile.path;
        });
    };
}

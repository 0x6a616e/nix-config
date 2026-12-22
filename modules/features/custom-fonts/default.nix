{ inputs, ... }: {
    imports = [
        inputs.flake-parts.flakeModules.easyOverlay
    ];
    perSystem = { pkgs, config, ... }: {
        overlayAttrs = {
            inherit (config.packages) vcr-osd-mono;
        };
        packages.vcr-osd-mono = pkgs.stdenvNoCC.mkDerivation {
            pname = "VCR-OSD-Mono";
            version = "1.0";
            src = ./VCR_OSD_MONO_1.001.ttf;
            dontUnpack = true;
            installPhase = ''
                install -Dm644 $src $out/share/fonts/truetype/VCR-OSD-Mono.ttf
            '';
        };
    };
}

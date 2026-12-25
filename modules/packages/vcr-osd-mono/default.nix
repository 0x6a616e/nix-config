{
    flake.overlays.vcr-osd-mono = _final: prev: {
        vcr-osd-mono = prev.stdenvNoCC.mkDerivation {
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

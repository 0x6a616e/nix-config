{ inputs, moduleWithSystem, self, ... }: {
    flake.nixosModules.workstation = moduleWithSystem(
        { self', ... }: { config, pkgs, ... }: {
            imports = [
                inputs.luciole.nixosModules.default
                inputs.noctalia.nixosModules.default
                inputs.umbriel.nixosModules.default
                self.nixosModules.base
            ];
            environment.systemPackages = with pkgs; [
                adwaita-icon-theme
                alacritty
                discord
                firefox
                gnome-text-editor
                loupe
                papers
                pass
                resources
                rose-pine-cursor
                showtime
                vlc
                wl-clipboard
            ];
            fonts = {
                fontconfig = {
                    enable = true;
                    defaultFonts = {
                        monospace = [ "JetBrainsMono Nerd Font" ];
                        sansSerif = [ "DejaVu Sans" ];
                        serif = [ "DejaVu Serif" ];
                    };
                };
                packages = with pkgs; [
                    dejavu_fonts
                    nerd-fonts.jetbrains-mono
                    vcr-osd-mono
                ];
            };
            nixpkgs.overlays = [
                self.overlays.alacritty
                self.overlays.umbriel
                self.overlays.noctalia
                self.overlays.vcr-osd-mono
            ];
            programs = {
                direnv.enable = true;
                gnupg.agent.enable = true;
                luciole.enable = true;
                noctalia = {
                    enable = true;
                    recommendedServices.enable = true;
                    package = pkgs.noctalia.wrap {
                        settings = self.noctaliaSettings.${config.networking.hostName};
                    };
                };
                umbriel = {
                    enable = true;
                    package = pkgs.umbriel.wrap {
                        settings = self.umbrielSettings.${config.networking.hostName};
                    };
                };
            };
            services = {
                displayManager.ly.enable = true;
                gvfs.enable = true;
                pipewire = {
                    enable = true;
                    alsa = {
                        enable = true;
                        support32Bit = true;
                    };
                    pulse.enable = true;
                };
                power-profiles-daemon.enable = true;
                upower.enable = true;
            };
        }
    );
}

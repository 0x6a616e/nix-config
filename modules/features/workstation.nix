{ inputs, moduleWithSystem, self, ... }: {
    flake.nixosModules.workstation = moduleWithSystem(
        { self', ... }: { config, pkgs, ... }: {
            imports = [
                self.nixosModules.kitty
                inputs.luciole.nixosModules.default
                inputs.noctalia.nixosModules.default
                inputs.umbriel.nixosModules.default
                self.nixosModules.base
            ];
            environment.systemPackages = with pkgs; [
                adwaita-icon-theme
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
                packages = [
                    pkgs.dejavu_fonts
                    pkgs.nerd-fonts.jetbrains-mono
                    pkgs.vcr-osd-mono
                ];
            };
            programs = {
                gnupg.agent.enable = true;
                luciole.enable = true;
                noctalia = {
                    enable = true;
                    recommendedServices.enable = true;
                    package = self'.packages.noctalia.wrap {
                        settings = self.noctaliaSettings.${config.networking.hostName};
                    };
                };
                umbriel = {
                    enable = true;
                    package = self'.packages.umbriel.wrap {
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

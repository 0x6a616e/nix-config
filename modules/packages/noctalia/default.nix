{ inputs, ... }: let
    tomlFormat = pkgs: pkgs.formats.toml { };
    noctaliaSettings = {
        core = {
            accessibility = {
                ui_scale = 1.1500000096857548;
            };
            bar.default = {
                enabled = false;
                capsule = true;
                capsule_fill = "surface";
                capsule_radius = 0;
                capsule_thickness = 0.9999999813735485;
                margin_ends = 0;
                radius = 0;
                scale = 1.400000013411045;
                thickness = 40;
            };
            config_version = 20;
            control_center = {
                hidden_tabs = [ "weather" "screen-time" ];
                shortcuts = [];
                width = 1200;
                calendar = {
                    show_events_card = false;
                    show_week_numbers = true;
                };
            };
            desktop_widgets = {
                enabled = false;
                schema_version = 2;
                widget_order = [];
            };
            idle = {
                behavior_order = [ "lock" "screen-off" "sleep" ];
                pre_action_fade_seconds = 0;
                behavior = {
                    "sleep" = {
                        action = "command";
                        command = "systemctl sleep";
                        enabled = true;
                        timeout = 3600.0;
                    };
                    lock = {
                        action = "lock";
                        enabled = true;
                        timeout = 600.0;
                    };
                    screen-off = {
                        action = "screen_off";
                        enabled = true;
                        timeout = 660.0;
                    };
                };
            };
            lockscreen = {
                blur_intensity = 0.0;
                fingerprint = false;
                tint_intensity = 0.0;
                transition = [ "fade" ];
                wallpaper = ./lockscreen.png;
            };
            shell = {
                corner_radius_scale = 0.0;
                font_family = "VCR OSD Mono";
                polkit_agent = true;
                settings_expand_all_groups = true;
                launcher = {
                    categories = false;
                    fetch_exchange_rates = false;
                    layout = "simple";
                    panels.ignored = [ "polkit" "setup-wizard" "test" "launcher" "wallpaper" ];
                    dmenu.entry.password-store = {
                        command = "find \"$HOME/.password-store\" -regex '.*gpg' -printf '%P\\n' | sed 's/\.gpg$//'";
                        label = "Password Store";
                        prefix = "pass";
                        glyph = "key";
                        global = false;
                        exec = "pass -c '{selection}'";
                    };
                };
                panel = {
                    clipboard_placement = "attached";
                    control_center_position = "center";
                    launcher_placement = "attached";
                    polkit_placement = "attached";
                    session_position = "center";
                };
                session = {
                    show_shortcuts = false;
                    actions = [
                        {
                            action = "command";
                            command = "systemctl hibernate";
                            countdown_seconds = 0.0;
                            enabled = true;
                            glyph = "hibernate";
                            label = "hibernate";
                            variant = "default";
                        }
                        {
                            action = "lock";
                            countdown_seconds = 0.0;
                            enabled = true;
                            variant = "default";
                        }
                        {
                            action = "logout";
                            countdown_seconds = 0.0;
                            enabled = true;
                            variant = "default";
                        }
                        {
                            action = "reboot";
                            countdown_seconds = 0.0;
                            enabled = true;
                            variant = "default";
                        }
                        {
                            action = "shutdown";
                            countdown_seconds = 0.0;
                            enabled = true;
                            variant = "destructive";
                        }
                    ];
                };
            };
            theme = {
                custom_palette = "my-palette";
                pure_black_dark = true;
                source = "custom";
                templates = {
                    builtin_ids = [ "luciole" ];
                    enable_builtin_templates = true;
                    enable_community_templates = false;
                };
            };
            wallpaper = {
                enabled = true;
                fill_color = "#000000";
                default.path = ./wallpaper.jpeg;
            };
            weather.enabled = false;
            widget = {
                session.actions.right = "session lock";
                workspaces.style = "minimal";
            };
        };
        desktop = {
            bar.default.monitor = {
                DP-1 = {
                    enabled = true;
                    center = [ "clock" ];
                    end = [ "tray" "notifications" "network" "bluetooth" "volume" "caffeine" "session" ];
                    start = [ "workspaces" ];
                };
                DP-2 = {
                    enabled = true;
                    center = [ "clock" ];
                    end = [ "session" ];
                    start = [ "workspaces" ];
                };
            };
            lockscreen.monitors = [ "DP-1" ];
            lockscreen_widgets = {
                enabled = true;
                schema_version = 2;
                widget_order = [ "lockscreen-login-box@DP-2" "lockscreen-login-box@DP-1" "lockscreen-widget-0000000000000001" ];
                grid = {
                    cell_size = 16;
                    major_interval = 4;
                    visible = true;
                };
                widget = {
                    "lockscreen-login-box@DP-1" = {
                        box_height = 128.0;
                        box_width = 768.0;
                        cx = 640.0;
                        cy = 784.0;
                        output = "DP-1";
                        placement_height = 1440.0;
                        placement_width = 2560.0;
                        rotation = 0.0;
                        type = "login_box";
                        settings = {
                            background_color = "surface_container";
                            background_opacity = 0.88;
                            background_radius = 12.0;
                            center_password_text = false;
                            input_opacity = 1.0;
                            input_radius = 6.0;
                            layout = "regular";
                            show_caps_lock = true;
                            show_keyboard_layout = false;
                            show_login_button = true;
                            show_media = false;
                            show_session_buttons = true;
                            show_unlock_hint = false;
                            show_weather = false;
                        };
                    };
                    "lockscreen-login-box@DP-2" = {
                        box_height = 196.0;
                        box_width = 810.0;
                        cx = 540.0;
                        cy = 1738.0;
                        output = "DP-2";
                        placement_height = 1920.0;
                        placement_width = 1080.0;
                        rotation = 0.0;
                        type = "login_box";
                        settings = {
                            background_color = "surface_container";
                            background_opacity = 0.88;
                            background_radius = 12.0;
                            center_password_text = false;
                            input_opacity = 1.0;
                            input_radius = 6.0;
                            layout = "regular";
                            show_caps_lock = true;
                            show_keyboard_layout = true;
                            show_login_button = true;
                            show_media = true;
                            show_session_buttons = true;
                            show_unlock_hint = true;
                            show_weather = true;
                        };
                    };
                    "lockscreen-widget-0000000000000001" = {
                        box_height = 128.0;
                        box_width = 768.0;
                        cx = 640.0;
                        cy = 656.0;
                        output = "DP-1";
                        placement_height = 1440.0;
                        placement_width = 2560.0;
                        rotation = 0.0;
                        type = "clock";
                        settings = {
                            background = false;
                            background_opacity = 1.0;
                            background_padding = 0;
                            background_radius = 0;
                            center_text = true;
                            clock_style = "digital";
                            font_family = "";
                            shadow = true;
                        };
                    };
                };
            };
        };
        laptop = {
            bar.default.monitor = {
                eDP-1 = {
                    enabled = true;
                    center = [ "clock" ];
                    end = [ "tray" "notifications" "network" "bluetooth" "volume" "brightness" "battery" "caffeine" "session" ];
                    start = [ "workspaces" ];
                };
            };
            lockscreen.monitors = [ "eDP-1" ];
            lockscreen_widgets = {
                enabled = true;
                schema_version = 2;
                widget_order = [ "lockscreen-login-box@eDP-1" "lockscreen-widget-0000000000000001" ];
                grid = {
                    cell_size = 16;
                    major_interval = 4;
                    visible = true;
                };
                widget = {
                    "lockscreen-login-box@eDP-1" = {
                        box_height = 128.0;
                        box_width = 832.0;
                        cx = 480.0;
                        cy = 604.0;
                        output = "eDP-1";
                        placement_height = 1080.0;
                        placement_width = 1920.0;
                        rotation = 0.0;
                        type = "login_box";
                        settings = {
                            background_color = "surface_container";
                            background_opacity = 0.88;
                            background_radius = 12.0;
                            center_password_text = false;
                            input_opacity = 1.0;
                            input_radius = 6.0;
                            layout = "regular";
                            show_caps_lock = true;
                            show_keyboard_layout = false;
                            show_login_button = true;
                            show_media = false;
                            show_session_buttons = true;
                            show_unlock_hint = false;
                            show_weather = false;
                        };
                    };
                    "lockscreen-widget-0000000000000001" = {
                        box_height = 128.0;
                        box_width = 832.0;
                        cx = 482.0;
                        cy = 476.0;
                        output = "eDP-1";
                        placement_height = 1080.0;
                        placement_width = 1920.0;
                        rotation = 0.0;
                        type = "clock";
                        settings = {
                            background = false;
                            background_opacity = 1.0;
                            background_padding = 0;
                            background_radius = 0;
                            center_text = true;
                            clock_style = "digital";
                            font_family = "";
                            shadow = true;
                        };
                    };
                };
            };
        };
    };
    noctaliaWrapper = pkgs: host: inputs.wrappers.lib.wrapPackage ({ config, lib, ... }: {
        constructFiles = {
            configHome = {
                relPath = "configHome";
                builder = "mkdir -p $2";
            };
            generatedPalette = {
                relPath = "${config.constructFiles.configHome.relPath}/noctalia/palettes/my-palette.json";
                content = builtins.readFile ./my-palette.json;
            };
            generatedConfig = {
                relPath = "${config.constructFiles.configHome.relPath}/noctalia/config.toml";
                content = let
                    configFile = (tomlFormat pkgs).generate "" (lib.recursiveUpdate noctaliaSettings.core noctaliaSettings.${host});
                in builtins.readFile configFile;
            };
        };
        inherit pkgs;
        package = inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default;
        env.NOCTALIA_CONFIG_HOME = config.constructFiles.configHome.path;
    });
in {
    flake.nixosModules.noctalia = { config, pkgs, ... }: {
        imports = [
            inputs.noctalia.nixosModules.default
        ];
        programs.noctalia = {
            enable = true;
            recommendedServices.enable = true;
            package = noctaliaWrapper pkgs config.networking.hostName;
        };
    };
}

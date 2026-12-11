{ inputs, moduleWithSystem, ... }: {
    flake.nixosModules.noctalia = moduleWithSystem(
        { self' , ... }: { config, ... }: let 
            hostname = config.networking.hostName;
            deviceSettings = {
                desktop = {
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
                server = {
                    idle = {
                        behavior_order = [ "lock" "screen-off" ];
                        pre_action_fade_seconds = 0;
                        behavior = {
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
                    lockscreen.monitors = [ "DP-1" ];
                    lockscreen_widgets = {
                        enabled = true;
                        schema_version = 2;
                        widget_order = [ "lockscreen-login-box@DP-1" "lockscreen-widget-0000000000000001" ];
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
            };
        in {
            imports = [
                inputs.noctalia.nixosModules.default
            ];
            programs.noctalia = {
                enable = true;
                recommendedServices.enable = true;
                package = self'.packages.noctalia.wrap {
                    settings = deviceSettings.${hostname};
                };
            };
        }
    );
    perSystem = { inputs', pkgs, ... }: {
        packages.noctalia = inputs.wrappers.lib.wrapPackage ({ config, lib, ... }: let
            tomlFormat = pkgs.formats.toml { };
        in {
            options = {
                settings = lib.mkOption { inherit (tomlFormat) type; };
            };
            config = {
                inherit pkgs;
                package = inputs'.noctalia.packages.default;
                env = {
                    NOCTALIA_CONFIG_HOME = "${config.constructFiles.configHome.path}";
                };
                settings = {
                    accessibility = {
                        ui_scale = 1.1500000096857548;
                    };
                    bar = {
                        default = {
                            capsule = true;
                            capsule_border = "surface";
                            capsule_fill = "surface";
                            capsule_foreground = "primary";
                            end = [ "tray" "notifications" "network" "bluetooth" "volume" "brightness" "battery" "caffeine" "session" ];
                            margin_ends = 0;
                            radius = 0;
                            scale = 1.4000000134110451;
                            start = [ "workspaces" ];
                            thickness = 40;
                        };
                    };
                    config_version = 18;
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
                    lockscreen = {
                        blur_intensity = 0.0;
                        fingerprint = false;
                        tint_intensity = 0.0;
                        transition = [ "fade" ];
                        wallpaper = "${../../../assets/lockscreen.png}";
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
                                exec = "${lib.getExe pkgs.pass} -c '{selection}'";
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
                                    action = "lock";
                                    countdown_seconds = 0.0;
                                    enabled = true;
                                    shortcut = "1";
                                    variant = "default";
                                }
                                {
                                    action = "logout";
                                    countdown_seconds = 0.0;
                                    enabled = true;
                                    shortcut = "2";
                                    variant = "default";
                                }
                                {
                                    action = "reboot";
                                    countdown_seconds = 0.0;
                                    enabled = true;
                                    shortcut = "3";
                                    variant = "default";
                                }
                                {
                                    action = "shutdown";
                                    countdown_seconds = 0.0;
                                    enabled = true;
                                    shortcut = "4";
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
                        default.path = "${../../../assets/wallpaper.jpeg}";
                    };
                    weather.enabled = false;
                    widget = {
                        session.actions.right = "session lock";
                        workspaces.style = "minimal";
                    };
                };
                constructFiles = {
                    configHome = {
                        relPath = "configHome";
                        builder = "mkdir -p $2";
                    };
                    customPalette = {
                        content = builtins.readFile ./my-palette.json;
                        relPath = "${config.constructFiles.configHome.relPath}/noctalia/palettes/my-palette.json";
                    };
                    generatedConfig = {
                        content = let
                            configFile = tomlFormat.generate "" config.settings;
                        in builtins.readFile configFile;
                        relPath = "${config.constructFiles.configHome.relPath}/noctalia/config.toml";
                    };
                };
            };
        });
    };
}

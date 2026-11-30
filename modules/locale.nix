{ pkgs, ... }:

{
  time.timeZone = "Europe/Oslo";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";
  services.xserver.xkb.layout = "us";

  # Japanese input via IBus + Mozc, typed on top of the us layout.
  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ mozc ];
  };

  home-manager.users.sindre = {
    # Mozc's default config, except it starts in hiragana instead of direct
    # input. `force` because Mozc writes this file itself on first launch.
    xdg.configFile."mozc/ibus_config.textproto" = {
      force = true;
      text = ''
        # proto-file: unix/ibus/ibus_config.proto
        # proto-message: mozc.ibus.Config
        # Reference: https://github.com/google/mozc/blob/master/docs/configurations.md#ibus

        engines {
          name : "mozc-jp"
          longname : "Mozc"
          layout : "default"
          layout_variant : ""
          layout_option : ""
          rank : 80
          symbol : "あ"
        }
        engines {
          name : "mozc-on"
          longname : "Mozc:あ"
          layout : "default"
          layout_variant : ""
          layout_option : ""
          rank : 99
          symbol : "あ"
          composition_mode : HIRAGANA
        }
        engines {
          name : "mozc-off"
          longname : "Mozc:A_"
          layout : "default"
          layout_variant : ""
          layout_option : ""
          rank : 99
          symbol : "A"
          composition_mode : DIRECT
        }
        active_on_launch: True
        mozc_renderer {
          enabled : True
          compatible_wayland_desktop_names : ["GNOME"]
        }
      '';
    };
  };
}

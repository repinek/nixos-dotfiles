{
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.modules.hardware.pipewire.system;
in {
  options.modules.hardware.pipewire.system = {
    enable = mkEnableOption "Audio";
    audioBuffer = mkOption {
      type = types.ints.unsigned;
      default = 1024;
      description = "Audio buffer size for PipeWire and SDL";
    };
  };

  config = mkIf cfg.enable {
    # Mic
    security.rtkit.enable = true;

    # PipeWire
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      wireplumber.enable = true; # Default value
    };

    environment.sessionVariables = {
      SDL_AUDIODRIVER = "pipewire";
      PIPEWIRE_LATENCY = "${toString cfg.audioBuffer}/48000";
    };
  };
}

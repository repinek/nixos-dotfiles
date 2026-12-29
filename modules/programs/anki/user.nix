{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.modules.programs.anki.user;
in {
  options.modules.programs.anki.user.enable = mkEnableOption "Anki";

  # https://www.youtube.com/watch?v=VqJn058GWQg
  # very good video, good setup
  config = mkIf cfg.enable {
    programs.anki = {
      enable = true;

      # Added by AI: Include the transitive orjson dependency in Anki's offline build
      package = pkgs.anki.overrideAttrs (finalAttrs: previousAttrs: {
        env =
          previousAttrs.env
          // {
            UV_FIND_LINKS = toString (pkgs.symlinkJoin {
              name = "anki-offline-wheels";
              paths = [
                previousAttrs.env.UV_FIND_LINKS
                pkgs.anki.python.pkgs.meteorjson.dist
              ];
            });
          };

        passthru =
          previousAttrs.passthru
          // {
            # Use the patched package when Home Manager adds its wrapper
            withAddons = addons:
              (previousAttrs.passthru.withAddons addons).override {
                anki = finalAttrs.finalPackage;
              };
          };
      });

      language = "uk_UA";

      reduceMotion = true;
      style = "native";

      addons = [
        # pkgs.ankiAddons.review-heatmap
        pkgs.ankiAddons.crowdanki

        (pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
          pname = "more-decks-stats-and-time-left";
          version = "2.9";
          src = pkgs.fetchFromGitHub {
            owner = "cjdduarte";
            repo = "MDS_Time_Left";
            rev = "4964216a1eaf03ec299ec2a3df1379108a9f9116";
            hash = "sha256-6Mi+JdbaabW2brxK8TEs7V+QU7h6EyNCixUcUbM4BOM=";
          };
          sourceRoot = "${finalAttrs.src.name}";
        }))

        # Buttons confirmation is very useful
        ((pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
            pname = "anki-advanced-review-bottombar";
            version = "3.6.1";
            src = pkgs.fetchFromGitHub {
              owner = "noobj2";
              repo = "Anki-Advanced-Review-Bottombar";
              rev = "7fd5c16090b5b7c0e2f26d040a6552680d29684c";
              hash = "sha256-ah51DWf1DbULF580hMj360R5qPh3fHnYM6KGBtJrgh8=";
            };
            sourceRoot = "${finalAttrs.src.name}";
          })).withConfig {
            config = {
              # This is real keys btw
              "Button_   Info Button" = false;
              "Button_   Skip Button" = false;
            };
          })

        # Taken from Faria video
        # https://www.youtube.com/watch?v=xc3kxYtDjJ4
        ((pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
            pname = "memory-forest";
            version = "1.8.0";
            src = pkgs.fetchFromGitHub {
              owner = "baraklevy20";
              repo = "memory-forest";
              rev = "fea5682d66a1f65d0d6435fe270034127792f157";
              hash = "sha256-lfn7Xbc8kM0SO08YwU7YxMjisUpJECJx/cZRsEMv5bc=";
            };
            sourceRoot = "${finalAttrs.src.name}";

            # Added by AI: restore Cherry blossom and adapt its river geometry for zooming
            postPatch = let
              cherryBlossomSrc = pkgs.fetchFromGitHub {
                owner = "baraklevy20";
                repo = "memory-forest";
                rev = "3b9e3a3cd3385febee13c8d06914e804ba2aec2a";
                hash = "sha256-tap2och22AhEcOpqIBuxtM2R/xY4/vaDJUscB60ilGg=";
              };
            in ''
              cp ${cherryBlossomSrc}/web/envs/cherry_blossom.{js,json} web/envs/
              substituteInPlace web/envs/cherry_blossom.js \
                --replace-fail 'AF.landOf(env).center(p)' 'AF.landOf(env).center(p, env)' \
                --replace-fail 'AF.landOf(env).halfWidth(p, env.W)' 'AF.landOf(env).halfWidth(p, env.W, env)'
            '';
          })).withConfig {
            config = {
              # https://github.com/baraklevy20/memory-forest/blob/fea5682d66a1f65d0d6435fe270034127792f157/config.json
              environment = "daily";
              weather = "auto";
              time_of_day = "auto";
              landscape = "daily";
              landmark = "daily";
              city = "Yekaterinburg";
            };

            # Added by AI: keep notifications dismissed and settings badges marked as seen
            # From me, omg that's awful from declarative perspective
            userFiles = pkgs.symlinkJoin {
              name = "memory-forest-user-files";
              paths = [
                (pkgs.writeTextDir "state.json" (builtins.toJSON {
                  repinek.recap."2026" = "dismissed";
                }))
                (pkgs.writeTextDir "news.json" (builtins.toJSON {
                  seen = [
                    "background-1.6"
                    "nature-custom-1.7"
                    "starry-night-free-1.4"
                    "settings-1.2"
                    "repainted-1.3"
                    "nature-custom-1.7:settings"
                    "background-1.6:settings"
                    "layout-1.4:settings"
                    "calendar-1.3:settings"
                  ];
                }))
              ];
            };
          })

        (pkgs.anki-utils.buildAnkiAddon (finalAttrs: {
          pname = "study-time-stats";
          version = "2.1.4";
          src = pkgs.fetchFromGitHub {
            owner = "iamjustkoi";
            repo = "StudyTimeStats";
            rev = "40753916b59d1664950f0bef2414fd7900edad92";
            hash = "sha256-yd/E1IK2Tu5jsYDwSf2og+y/oDS3ihgdOc1cEYWNTiw=";
          };
          sourceRoot = "${finalAttrs.src.name}";
        }))
      ];
    };
  };
}

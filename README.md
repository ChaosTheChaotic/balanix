# Balanix
The nix way to manage balatro and all its addons

## Installation
Ensure you have a balatro source, as you are required to own it to use this, and this module wraps pkgs.balatro
If you were already using balatro via pkgs.balatro this step may be skipped
The following is a tutorial for installing Balatro.exe so pkgs.balatro may find it:
1. Place your balatro exe file in some folder that does not get in your way
2. Name the balatro file `Balatro.exe`
3. Run:
```bash
nix-store --add-fixed sha256 Balatro.exe
```
Now you may install the actual flake
Add to `flake.nix`:
```nix
{
    inputs = {
        balanix.url = "github:ChaosTheChaotic/balanix";
    };
}
```

Then import it

### Home manager (Recomended)
Simply add to any home manager configuration file (i.e `home.nix`):
```nix
imports = [ inputs.balanix.homeManagerModules.default ];
```

### NixOS (System-wide)
Simply add to a nix configuration file (i.e `configuration.nix`):
```nix
imports = [ inputs.balanix.nixosModules.default ];
```

### Without flakes
Simply add to any nix configuartion file (home manager or not):
```nix
imports = [ (fetchTarball "https://github.com/ChaosTheChaotic/balanix/archive/master.tar.gz" + "/module.nix") ]
```
Though note that this has not been tested.

## Basic Configuration
The game can be enabled and various options tweaked using:
```nix
programs.balatro = {
    enable = true;
    # This option allows you to override the path the game is at if you do not have a .exe file
    # This option takes in a path or URL to fetch from.
    # Consult the nixpkgs balatro package for this and how to use it.
    src-path = null;
    # The following options are not incredibly important for most people:
    package = pkgs.balatro; # This allows overriding of the balatro package if needed
    love-package = pkgs.love; # This allows overriding of the love package if needed
    bridgePatch = true; # This enables the bridge patch found in pkgs.balatro
    linuxPatch = true; # This enables the patch for linux support found in pkgs.balatro
};
```

## Modding Balatro
Mods may be configured for the game using the following options:
```nix
programs.balatro = {
    enable = true;
    mods = {
        enable = true;
        modList = [
            ./some-mod/my-mod # Local paths are supported
            inputs.myMod # Flake inputs are supported
            "github:owner/repo/hash" # Git repos WITH hashes are supported
            # If you do not want to use a hash for the above, handle it in flake inputs
            "https://some-source.com/downloads/some-file.tar.gz?narHash=" # Compressed files are supported WITH hashes (provided after narHash)
            # Again, if you do not want to have to use a hash, use a nix fetcher or flake inputs
            {
                src = "local path or hash";
                name = "Folder name of the mod";
                enabled = true; # Toggles if the mod should be enabled/disabled
                patches = [
                    # These are patches that may be applied to the mod
                    { patch = ./fixes/mod-fix.patch } # .patch files are supported (in p1 format to ensure the right file is patched for those interested)
                    {
                        # Patching using a regex find and replace is also supported
                        file = "main.lua"; # The file to look into relative to the mod root
                        regex = "expr.*$"; # The regex to search for within the file
                        replace = ""; # The text to replace the regex match with
                    }
                ];
            }
        ];
        # Some of the options less important for most people
        doMetaChecks = true; # This checks that the mods do not have conflicts or missing dependencies
        # Note that doMetaChecks actually runs after the patch step. This means that any patches to .json are handled properly
        lovely-injector-package = pkgs.lovely-injector; # The lovely-injector package to use to inject mods in
    };
};
```

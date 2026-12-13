# ---------------------------------------------------------------------------
# NixOS workflow helpers for the traditional /etc/nixos configuration.
#
# Installed by this repo's migration script at:
#   ~/.config/fish/conf.d/nixos-workflow.fish
#
# This replaces the old flake-oriented helper (edit-nix / rebuild-nix /
# save-gnome) that lived in ~/nixos-config. The repo is now only a backup.
# ---------------------------------------------------------------------------

# edit-nix [target]
#   edit-nix            -> /etc/nixos/configuration.nix
#   edit-nix xfce       -> /etc/nixos/xfce.nix
#   edit-nix home       -> /etc/nixos/home.nix
#   edit-nix hardware   -> /etc/nixos/hardware-configuration.nix
#   edit-nix all        -> configuration.nix + xfce.nix + home.nix
#   edit-nix <path>     -> any file (absolute or relative), via sudoedit
function edit-nix --description "Edit files in /etc/nixos with sudoedit"
    set -l what $argv[1]
    set -l files

    switch "$what"
        case '' system
            set files /etc/nixos/configuration.nix
        case xfce
            set files /etc/nixos/xfce.nix
        case home
            set files /etc/nixos/home.nix
        case hardware
            set files /etc/nixos/hardware-configuration.nix
        case all
            set files /etc/nixos/configuration.nix /etc/nixos/xfce.nix /etc/nixos/home.nix
        case '-h' '--help'
            echo "Usage:"
            echo "  edit-nix            configuration.nix"
            echo "  edit-nix xfce       xfce.nix"
            echo "  edit-nix home       home.nix"
            echo "  edit-nix hardware   hardware-configuration.nix"
            echo "  edit-nix all        configuration.nix + xfce.nix + home.nix"
            echo "  edit-nix PATH       any file, via sudoedit"
            return 0
        case '*'
            set files $argv
    end

    if command -q sudoedit
        command sudoedit $files
    else
        command sudo -e $files
    end
end


# rebuild-nix [options]
#   rebuild-nix                  apply /etc/nixos to the running system
#   rebuild-nix --boot           build for next boot, don't switch now
#   rebuild-nix --test           activate for this session only
#   rebuild-nix --build          build only, do not activate
#   rebuild-nix --rollback       go back to the previous generation
#   rebuild-nix --update         update the nixos + home-manager channels, then rebuild
#   rebuild-nix --upgrade 27.05  switch channels to a new release, then rebuild
#
# Options can be combined, e.g.  rebuild-nix --update --boot
# system.stateVersion / home.stateVersion are intentionally never changed.
function rebuild-nix --description "Rebuild NixOS from /etc/nixos"
    set -l action switch
    set -l rollback 0
    set -l do_update 0
    set -l upgrade_ver
    set -l passthrough

    set -l i 1
    while test $i -le (count $argv)
        set -l arg $argv[$i]
        switch "$arg"
            case '-h' '--help'
                echo "Usage:"
                echo "  rebuild-nix                  switch the running system to /etc/nixos"
                echo "  rebuild-nix --boot           build for next boot without switching now"
                echo "  rebuild-nix --test           activate for this session only"
                echo "  rebuild-nix --build          build only, do not activate"
                echo "  rebuild-nix --rollback       roll back to the previous generation"
                echo "  rebuild-nix --update         update channels, then rebuild"
                echo "  rebuild-nix --upgrade X.YY   switch to NixOS X.YY channels, then rebuild"
                return 0
            case '-u' '--update'
                set do_update 1
            case '--upgrade'
                set i (math $i + 1)
                if test $i -gt (count $argv)
                    echo "rebuild-nix --upgrade: missing version, e.g. rebuild-nix --upgrade 27.05" >&2
                    return 1
                end
                set upgrade_ver $argv[$i]
                if not string match -qr '^[0-9][0-9]\.[0-9][0-9]$' -- $upgrade_ver
                    echo "rebuild-nix --upgrade: version must look like 27.05" >&2
                    return 1
                end
            case '--boot'
                set action boot
            case '--test'
                set action test
            case '--build'
                set action build
            case '--switch'
                set action switch
            case '--rollback'
                set rollback 1
            case '*'
                set -a passthrough $arg
        end
        set i (math $i + 1)
    end

    if set -q upgrade_ver
        echo "==> Switching channels to NixOS $upgrade_ver"
        echo "    (system.stateVersion / home.stateVersion are intentionally NOT changed)"
        command sudo nix-channel --add "https://nixos.org/channels/nixos-$upgrade_ver" nixos
        or return 1
        command sudo nix-channel --add "https://github.com/nix-community/home-manager/archive/release-$upgrade_ver.tar.gz" home-manager
        or return 1
        command sudo nix-channel --update nixos home-manager
        or return 1
    else if test $do_update -eq 1
        echo "==> Updating nixos and home-manager channels..."
        command sudo nix-channel --update nixos home-manager
        or begin
            echo "rebuild-nix: nix-channel --update failed" >&2
            return 1
        end
    end

    if test $rollback -eq 1
        command sudo nixos-rebuild switch --rollback $passthrough
    else
        command sudo nixos-rebuild $action $passthrough
    end
end

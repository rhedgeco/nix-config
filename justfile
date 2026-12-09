current_host := `hostname -s`
current_user := `whoami`

# lists the available `just` commands
default:
    @just help

# lists the available `just` commands
help:
    @just --list

# updates the lockfile for this flake
update *inputs:
    nix flake update --flake . {{ inputs }}
    @echo -e "\033[1;32mUPDATE COMPLETE\033[0m"

# checks every item in the flake for errors
check:
    nix flake check .
    @echo -e "\033[1;32mALL CHECKS PASSED\033[0m"

# opens a nix repl shell
inspect:
    nix repl .

# builds the `host` configuration and launches it in a vm
vm host=current_host *args:
    nixos-rebuild --flake .#{{ host }} build-vm {{ args }}
    ./result/bin/run-*-vm

# does a dry build of the `host` configuration (defaults to the current host)
dry-build host=current_host *args:
    nixos-rebuild --flake .#{{ host }} dry-build {{ args }}

# builds and activates the `host` configuration (defaults to the current host)
switch host=current_host:
    nixos-rebuild --flake .#{{ host }} switch --sudo

# builds and enables the `host` configuration for next boot (defaults to the current host)
boot host=current_host:
    nixos-rebuild --flake .#{{ host }} boot --sudo
    @gum confirm "Reboot Now?" --default="No"
    @reboot

# collects all leftover nix garbage older than `period` (defaults to 30d)
clean period="30d":
    @gum confirm "Are you sure you want to delete nix content older than {{ period }}?" --default="No"
    nix-collect-garbage --delete-older-than {{ period }}

# deletes and removes everything not related to the current running system
purge:
    @gum confirm "Are you sure you want to delete *all* old nix content?" --default="No"
    nix-collect-garbage -d

# yoinks specific `user` content from a `host` (defaults to the current user and host)
yoink user=current_user host=current_host:
    yoink -r ./modules/hosts/{{ host }}/{{ user }}

{ pkgs, ... }:

let
  setup-ssh = pkgs.writeShellApplication {
    name = "setup-ssh";

    # Automatically ensures openssh (ssh-keygen, ssh-copy-id) is available
    runtimeInputs = [ pkgs.openssh ];

    text = ''
      if [ "$#" -lt 2 ]; then
        echo "Usage: setup-ssh <username> <remote_host> [key_path]"
        echo "Example: setup-ssh ubuntu 192.168.1.50"
        exit 1
      fi

      USER="$1"
      HOST="$2"
      KEY_PATH="''${3:-$HOME/.ssh/id_ed25519}"

      mkdir -p "$HOME/.ssh"
      chmod 700 "$HOME/.ssh"

      if [ ! -f "$KEY_PATH" ]; then
        echo "Generating new ed25519 key at $KEY_PATH..."
        ssh-keygen -t ed25519 -f "$KEY_PATH" -N ""
      else
        echo "Using existing key at $KEY_PATH..."
      fi

      echo "Copying public key to $USER@$HOST..."
      ssh-copy-id -i "''${KEY_PATH}.pub" "''${USER}@''${HOST}"

      echo "Done! Connect with: ssh ''${USER}@''${HOST}"
    '';
  };
in
{
  # If importing into Home Manager (home.nix), comment out the line above and uncomment below:
  home.packages = [ setup-ssh ];
}


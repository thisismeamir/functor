{ config, ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = false;
      command_timeout = 500;

      format = "$directory$git_branch$git_status$nix_shell$cmd_duration$battery$line_break$character";

      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
      };

      git_branch = {
        format = "[$symbol$branch]($style) ";
      };

      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
      };

      nix_shell = {
        disabled = false;
        format = "[$symbol$state( \\($name\\))]($style) ";
        symbol = "nix ";
      };

      cmd_duration = {
        min_time = 2000;
        format = "took [$duration]($style) ";
      };

      battery = {
        disabled = !config.functor.shell.showBattery;
        full_symbol = "100% ";
        charging_symbol = "chg ";
        discharging_symbol = "bat ";
        display = [
          {
            threshold = 30;
            style = "bold red";
          }
        ];
      };
    };
  };
}


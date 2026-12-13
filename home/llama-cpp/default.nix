{ pkgs, config, ... }:

let
  port = 8080;
  modelsDir = "${config.home.homeDirectory}/models";
in
{
  home.packages = [ pkgs.llama-cpp ];

  # Pi's built-in llama.cpp provider reads this, so no /login is needed.
  home.sessionVariables.LLAMA_BASE_URL = "http://127.0.0.1:${toString port}";

  # Router mode (no --model): Pi's /llama command downloads, loads, and
  # unloads models. One model at a time, and it sleeps after 10 idle minutes
  # to give the memory back.
  launchd.agents.llama-server = {
    enable = true;
    config = {
      ProgramArguments = [
        "${pkgs.llama-cpp}/bin/llama-server"
        "--models-dir"
        modelsDir
        "--no-models-autoload"
        "--models-max"
        "1"
        "--sleep-idle-seconds"
        "600"
        "--jinja"
        "--host"
        "127.0.0.1"
        "--port"
        (toString port)
        "-ngl"
        "999"
        "-c"
        "65536"
      ];
      RunAtLoad = true;
      KeepAlive = true;
      StandardOutPath = "${config.home.homeDirectory}/Library/Logs/llama-server.log";
      StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/llama-server.log";
    };
  };

  home.file."models/.keep".text = "";
}

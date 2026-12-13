{ ... }:

{
  imports = [
    ../home/aws-agent-toolkit
  ];

  programs.git.settings.user.email = "chaskell35@gmail.com";

  programs.claude-code.enable = true;
  programs.pi-coding-agent.enable = true;
}

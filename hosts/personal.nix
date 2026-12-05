{ ... }:

{
  imports = [
    ../home/aws-agent-toolkit
  ];

  programs.git.settings.user.email = "chaskell35@gmail.com";

  programs.claude-code.enable = true;
}

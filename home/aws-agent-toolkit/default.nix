{ pkgs, aws-agent-toolkit, ... }:

let
  awsCore = "${aws-agent-toolkit}/plugins/aws-core";
in
{
  # Both agents launch the AWS MCP server through uvx.
  home.packages = [ pkgs.uv ];

  # The plugin bundles the aws-core skills and the aws-mcp server.
  programs.claude-code.plugins.aws-core = awsCore;

  # OpenCode has no plugin format, so wire up the same skills and MCP server
  # (mirrors plugins/aws-core/.mcp.json).
  programs.opencode = {
    skills = "${awsCore}/skills";
    settings.mcp.aws-mcp = {
      type = "local";
      command = [
        "uvx"
        "--from"
        "git+https://github.com/aws/mcp-proxy-for-aws@a5dd25e0ad99d0d874f2b779435b12b10932eae7"
        "mcp-proxy-for-aws"
        "https://aws-mcp.us-east-1.api.aws/mcp"
        "--skip-auth"
        "--metadata"
        "INSTALL_SOURCE=agent-toolkit-core"
      ];
    };
  };
}

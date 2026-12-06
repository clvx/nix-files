{
  programs.omp.settings = {
    # --------------------------------------------------
    # Skills and custom commands
    # --------------------------------------------------

    skills = {
      # Discover reusable workflows so they can be loaded on demand rather than always in context.
      enabled = true;
      # Keep project Claude skills out of discovery unless that source is explicitly needed.
      enableClaudeProject = false;
      # Make personal native skills available across checkouts.
      enablePiUser = true;
      # Discover native project skills so repo-specific workflows can travel with the code.
      enablePiProject = true;
      # Reuse personal Agents-format skills across compatible tools.
      enableAgentsUser = true;
      # Discover shared Agents-format skills that the project keeps with its source.
      enableAgentsProject = true;
      # Expose discovered skills as slash commands for explicit invocation.
      enableSkillCommands = true;
    };

    commands = {
      # Do not import Claude project commands into the slash-command namespace.
      enableClaudeProject = false;
      # Do not import OpenCode project commands into the slash-command namespace.
      enableOpencodeProject = false;
    };
  };
}

{
  programs.omp.settings = {
    # --------------------------------------------------
    # Subagents and workspace isolation
    # --------------------------------------------------

    task = {
      isolation = {
        # Let tasks request their own checkout when concurrent edits would interfere.
        enabled = true;
        # Keep isolated changes out of the parent checkout until reviewed.
        apply = false;
        # Use patches for isolated changes so integration does not require merging branches.
        merge = "patch";
      };

      # Bound simultaneous subagents to limit provider pressure and contention.
      maxConcurrency = 4;
      # Cap worker threads if concurrency is later raised; this does not force workers to start.
      workerThreads = 4;
      # Allow direct delegation but prevent child agents from recursively spawning more work.
      maxRecursionDepth = 1;

      # Set a per-agent request budget so expensive tasks wrap up rather than loop indefinitely.
      softRequestBudget = 50;
      # Warn agents at the soft limit so they can deliver useful partial findings.
      softRequestBudgetNotice = true;

      # Stop each subagent after 15 wall-clock minutes, including hung provider streams.
      maxRuntimeMs = 900000;

      # Cap requested subagent reasoning effort to bound the cost of individual calls.
      maxEffort = "high";
      # Wait for the full task call before launching agents so incomplete batches cannot start work.
      speculativeLaunch = false;
      # Let the judge suggest independent work without automatically delegating it.
      autoParallel = "suggest";

      # Give subagent edits LSP feedback before their changes come back for review.
      enableLsp = true;
      # Keep other OMP instances from reading these agents' output or waking them with messages.
      crossInstance = false;
      # Let agents coordinate directly when they find dependencies or conflicting changes.
      peerMessaging = true;

      # Show the resolved subagent model so overrides are visible during a run.
      showResolvedModelBadge = true;
    };

    # Let OMP pick the available isolation backend instead of hard-coding one for every host.
    isolation.backend = "auto";

    # --------------------------------------------------
    # Planning and recovery
    # --------------------------------------------------

    # Expose checkpoint and rewind tools for recovering conversational context.
    checkpoint.enabled = true;

    plan = {
      # Allow read-only exploration and plan review before authorizing execution.
      enabled = true;
      # Keep ordinary sessions ready to work; opt into plan mode when needed.
      defaultOnStartup = false;
      # Save approved plans on completion so they can be revisited outside the session.
      autosave = true;
    };

    goal = {
      # Track a session objective when work spans more than one turn.
      enabled = true;
      # Show the active goal's token budget in the status line so progress is visible.
      statusInFooter = true;
    };
  };
}

{
  programs.omp.settings = {
    # --------------------------------------------------
    # Model selection and behavior
    # --------------------------------------------------

    # Ask OpenAI Responses and Codex for moderate detail without terse or sprawling answers.
    textVerbosity = "medium";
    # Steer replies toward practical recommendations and concrete next steps.
    personality = "pragmatic";
    # On supported models, show short progress notes between tool calls during long turns.
    thinkingProgressUpdates = true;
    # Balance reasoning depth and turn latency when no model-specific effort is set.
    defaultThinkingLevel = "medium";

    modelRoles = {
      # Use medium effort for ordinary coding and review work.
      default = "openai-codex/gpt-6.2-sol:medium";
      # Reserve high effort for difficult debugging or design work.
      slow = "openai-codex/gpt-6.2-sol:high";
      # Give planning the same deeper reasoning as other hard problems.
      plan = "@slow";
      # Keep lightweight requests quick with low reasoning effort.
      smol = "openai-codex/gpt-6.2-sol:low";
      # Reuse the lightweight role for routine commit work.
      commit = "@smol";
      # Give the task role the same model and effort as ordinary work.
      task = "@default";
    };

    # Cycle by increasing effort so each shortcut press has a predictable destination.
    cycleOrder = [
      "smol"
      "default"
      "slow"
    ];

    # --------------------------------------------------
    # Provider fallback and quota management
    # --------------------------------------------------

    retry = {
      # Retry recoverable API failures instead of restarting the turn manually.
      enabled = true;
      # Keep a turn moving on a configured backup if the primary runs out of quota.
      modelFallback = true;
      # Restrict model switching to usage limits rather than switching on other API errors.
      fallbackOn = "usage-limit";
      # Return to the primary after its cooldown instead of staying on the backup.
      fallbackRevertPolicy = "cooldown-expiry";

      # Use known coding-plan balances to switch before hitting a hard quota limit.
      usageAwareFallback = true;
      # Treat the primary as near its quota limit while 5% still remains.
      usageReservePct = 5;
      # Ask before spending into the reserve when all same-provider accounts are below it.
      usageReservePolicy = "confirm";

      # Try fallback models in list order, preserving the effort profile of each role.
      fallbackChains = {
        # Keep medium effort for general work when switching from Codex to OpenAI.
        default = [
          "openai/gpt-6.2-sol:medium"
        ];
        # Keep simple requests on low effort even when the primary is unavailable.
        smol = [
          "openai/gpt-6.2-sol:low"
        ];
        # Retain high effort on difficult work after changing providers.
        slow = [
          "openai/gpt-6.2-sol:high"
        ];
        # Keep deeper reasoning available for plans during quota recovery.
        plan = [
          "openai/gpt-6.2-sol:high"
        ];
        # Avoid raising the reasoning cost of routine commit work during fallback.
        commit = [
          "openai/gpt-6.2-sol:low"
        ];
        # Keep delegated work on the default effort profile during fallback.
        task = [
          "openai/gpt-6.2-sol:medium"
        ];
      };
    };

    codexResets = {
      # Save Codex reset credits for manual use rather than spending them on 5-hour limits.
      autoRedeem5h = "no";
      # Keep weekly-limit reset credits under the same manual control.
      autoRedeemWeekly = "no";
    };

    # --------------------------------------------------
    # Session cost controls (USD)
    # --------------------------------------------------

    session = {
      # Warn once at this USD spend across the session and its subagents.
      warnCost = 2.0;
      # Stop sending model requests at this USD spend to bound session-tree costs.
      maxCost = 10.0;
    };
  };
}

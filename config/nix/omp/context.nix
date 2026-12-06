{
  programs.omp.settings = {
    # --------------------------------------------------
    # Context management
    # --------------------------------------------------

    # Use standard context windows to avoid potential extended-context pricing.
    extendedContext = false;

    compaction = {
      # Compact long sessions automatically so they can continue within the context window.
      enabled = true;
      # Check at safe tool-loop boundaries so a long single turn can compact in time.
      midTurnEnabled = true;
      # Prepare summaries in the background to reduce pauses at the compaction threshold.
      asyncEnabled = true;
      # Prune superseded reads of a file so stale copies do not consume context.
      supersedeReads = true;
      # Prune consumed low-value tool results, such as empty searches, to reduce context noise.
      dropUseless = true;
      # Keep a recent-token budget verbatim so active work survives compaction in detail.
      keepRecentTokens = 20000;
    };
  };
}

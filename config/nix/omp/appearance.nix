{
  programs.omp.settings = {
    # --------------------------------------------------
    # Terminal UI and Vim integration
    # --------------------------------------------------

    # Use Nerd Font glyphs for recognizable icons in a compatible terminal.
    symbolPreset = "nerd";

    tui = {
      # Use familiar Vim motions and text objects in the prompt editor.
      vimMode = true;
      # Start prompts ready to type without an extra mode switch.
      vimStartMode = "insert";
      # Make yanked text available outside OMP without an explicit register prefix.
      vimYankToClipboard = true;
      # Show a partially entered Vim command so its pending count or operator is visible.
      vimShowCommand = true;

      # Render Mermaid as readable terminal diagrams rather than source blocks.
      renderMermaid = true;
      # Render diagrams and charts inline on terminals that support graphics.
      renderSvg = true;
      # Use theme colors to make headings, inline code, and table headers easier to scan.
      colorfulMarkdown = true;
      # Show link destinations even when terminal hyperlinks hide them behind a label.
      showLinkUrl = true;
    };

    statusLine = {
      # Keep the fuller status readout so routine checks do not need a separate panel.
      preset = "full";
      # Mark context use and the compaction threshold on the box composer line.
      contextLine = "annotated";
    };

    composer = {
      # Show generation speed to distinguish a slow stream from a stalled one.
      tokenRate = true;
      # Identify the active provider at a glance, especially after fallback.
      providerIcon = true;
    };

    display = {
      # Show per-turn token counts so unusually large requests stand out.
      showTokenUsage = true;
      # Show end-to-end turn time, including tools, to spot slow interactions.
      showTurnTime = true;
      # Mark prompt-cache misses to help explain jumps in token cost or latency.
      cacheMissMarker = true;

      # Show what pinned subagents are doing without opening their sessions.
      subagentLivePreview = true;
      # Keep a compact jump list so pinned agents do not crowd the composer.
      pinnedAgents = "collapsed";
      # Keep detailed tool cards in the transcript for easier inspection.
      toolActivity = "detailed";
    };

    # --------------------------------------------------
    # Interaction and notifications
    # --------------------------------------------------

    input = {
      # Require a second Ctrl+D on an empty editor to avoid accidental exits.
      confirmExit = "double";
      # Require a second Ctrl+C before discarding a draft prompt.
      confirmClear = "double";
      # Confirm Escape before interrupting an active turn; the Stop control stays immediate.
      confirmInterrupt = true;
    };

    # Notify when a turn ends or a plan needs review so the terminal need not stay in view.
    completion.notify = "on";
    # Notify on errors so failed turns do not go unnoticed in the background.
    error.notify = "on";
  };
}

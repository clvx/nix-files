{
  programs.omp.settings = {
    # --------------------------------------------------
    # Persistent memory
    #
    # Disabled until explicitly configured.
    # --------------------------------------------------

    # Do not select a backend that stores memory across sessions.
    memory.backend = "off";
    # Leave the legacy local-memory flag off; use memory.backend to choose a backend.
    memories.enabled = false;
    # Do not automatically turn completed work into persistent lessons or managed skills.
    autolearn.enabled = false;
  };
}

{
  programs.omp.settings = {
    # --------------------------------------------------
    # Tool permissions
    # --------------------------------------------------

    tools = {
      # Avoid routine workspace approval prompts while keeping higher-risk calls gated.
      approvalMode = "write";
      # Make Enter inert at approval prompts so a habitual keypress cannot answer one.
      approvalKeys = "strict";

      # Require explicit approval under credential, secret, and agent-state paths.
      restrictedFolders = [
        "~/.ssh"
        "~/.gnupg"
        "~/.aws"
        "~/.kube"
        "~/.azure"
        "~/.docker"
        "~/.config/gcloud"
        "~/.config/gh"
        "~/.config/sops"
        "~/.local/share/keyrings"
        "~/.omp/agent"
        "/run/agenix"
        "/run/agenix.d"
        "/run/secrets"
        "/run/secrets.d"
      ];

      approval = {
        # Review shell commands before they can affect the machine or external systems.
        bash = "prompt";
        # Ask before running Python or JavaScript with access to the local environment.
        eval = "prompt";
        # Allow routine source inspection without prompts; restricted paths still ask.
        read = "allow";
        # Allow routine edits without prompts; restricted paths still ask.
        edit = "allow";
      };

      # Ask the agent to state its intent before tool calls so actions are easier to audit.
      intentTracing = true;
      # Stop in-band generation when the model invents a tool result instead of running it.
      abortOnFabricatedResult = true;
    };

    # --------------------------------------------------
    # Shell command policies
    # --------------------------------------------------

    bash = {
      # Guard the main checkout against Git commands that can discard or move shared work.
      gitGuard = true;
      # Do not opt in to per-command approval of literal && chains.
      allowCompoundCommands = false;

      # Match specific shell rules ahead of the catch-all so sensitive cases keep their policy.
      patterns = [
        # Terraform
        # Block Terraform applies; infrastructure changes are a manual step.
        {
          match = "terraform apply*";
          approval = "deny";
        }
        # Block Terraform destroys to prevent automated teardown.
        {
          match = "terraform destroy*";
          approval = "deny";
        }
        # Keep the apply block when Terraform has arguments before the subcommand.
        {
          match = "terraform * apply*";
          approval = "deny";
        }
        # Keep the destroy block when Terraform has arguments before the subcommand.
        {
          match = "terraform * destroy*";
          approval = "deny";
        }

        # Terragrunt
        # Block Terragrunt applies for the same manual infrastructure boundary.
        {
          match = "terragrunt apply*";
          approval = "deny";
        }
        # Block Terragrunt destroys so teardown cannot be delegated.
        {
          match = "terragrunt destroy*";
          approval = "deny";
        }
        # Block multi-module applies, whose scope can span environments.
        {
          match = "terragrunt run-all apply*";
          approval = "deny";
        }
        # Block multi-module destroys to prevent cascading teardown.
        {
          match = "terragrunt run-all destroy*";
          approval = "deny";
        }

        # Kubernetes
        # Block Kubernetes deletes to prevent automated removal of cluster resources.
        {
          match = "kubectl delete*";
          approval = "deny";
        }
        # Keep the delete block when context or namespace flags precede the subcommand.
        {
          match = "kubectl * delete*";
          approval = "deny";
        }
        # Check the cluster target and manifest before approving an apply.
        {
          match = "kubectl apply*";
          approval = "prompt";
        }

        # Git
        # Confirm which commits and remote are involved before publishing.
        {
          match = "git push*";
          approval = "prompt";
        }
        # Block hard resets so local work is not discarded from an agent command.
        {
          match = "git reset --hard*";
          approval = "deny";
        }
        # Block common forced cleans so untracked work is not deleted.
        {
          match = "git clean -f*";
          approval = "deny";
        }

        # System administration
        # Confirm the target and operation before a NixOS rebuild.
        {
          match = "nixos-rebuild*";
          approval = "prompt";
        }
        # Review privileged commands before they can make system-wide changes.
        {
          match = "sudo *";
          approval = "prompt";
        }

        # Default policy — must remain last
        # Ask for explicit approval on commands not covered by a more specific rule.
        {
          match = "*";
          approval = "prompt";
        }
      ];
    };

    # --------------------------------------------------
    # Evaluation environment
    # --------------------------------------------------

    eval = {
      # Allow Python for data inspection and scripts when a shell command is a poor fit.
      py = true;
      # Allow JavaScript for Bun-based scripting and OMP eval APIs.
      js = true;
      # Avoid automatically creating the managed JavaScript package environment.
      autoProvision = false;
      # Keep eval-defined tools out of subagent sessions while still allowing direct eval.
      tools.enabled = false;
    };

    # --------------------------------------------------
    # Security and privacy
    # --------------------------------------------------

    # Keep traces, logs, and metrics from being exported to configured OTLP endpoints.
    telemetry.otlpExportEnabled = false;

    dev = {
      # Disable automated tool issue reports rather than sending them during normal work.
      autoqa = false;
      # Record explicit non-consent so automatic issue reporting stays unapproved.
      autoqaConsent = "denied";
    };

    # Do not let a checkout add MCP servers through its project config.
    mcp.enableProjectConfig = false;

    # Do not open a collaboration room just by starting an interactive session.
    collab.autoStart = "off";
    # Run secret redaction on /share snapshots before upload.
    share.redactSecrets = true;
    # Send images inline rather than publishing them through an image URL backend.
    images.urls.enabled = false;
    # Keep desktop screenshots, accessibility data, and input out of agent eval.
    computer.enabled = false;
    # Keep normal tool output and find ordering instead of experimental Spotlight shaping.
    spotlight.experiment.enabled = false;
  };
}

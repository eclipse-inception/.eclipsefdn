local orgs = import 'vendor/otterdog-defaults/otterdog-defaults.libsonnet';

orgs.newOrg('technology.inception', 'eclipse-inception') {
  settings+: {
    description: "A semantic annotation platform offering intelligent annotation assistance and knowledge management.",
    members_can_change_project_visibility: false,
    members_can_change_repo_visibility: false,
    members_can_create_teams: false,
    members_can_delete_repositories: false,
    name: "Eclipse INCEpTION project",
    packages_containers_internal: false,
    packages_containers_public: false,
    web_commit_signoff_required: false,
    workflows+: {
      actions_can_approve_pull_request_reviews: false,
    },
  },
  secrets+: [
    orgs.newOrgSecret('GPG_KEY_ID') {
      value: "pass:bots/technology.inception/gpg/key_id",
    },
    orgs.newOrgSecret('GPG_PASSPHRASE') {
      value: "pass:bots/technology.inception/gpg/passphrase",
    },
    orgs.newOrgSecret('GPG_PRIVATE_KEY') {
      value: "pass:bots/technology.inception/gpg/secret-subkeys.asc",
    },
    orgs.newOrgSecret('CENTRAL_SONATYPE_TOKEN_PASSWORD') {
      value: "pass:bots/technology.inception/central.sonatype.org/token-password",
    },
    orgs.newOrgSecret('CENTRAL_SONATYPE_TOKEN_USERNAME') {
      value: "pass:bots/technology.inception/central.sonatype.org/token-username",
    },
  ],
  _repositories+:: [
    orgs.newRepo('eclipse-inception.github.io') {
      allow_merge_commit: true,
      allow_update_branch: false,
      dependabot_security_updates_enabled: true,
      description: "Website of the INCEpTION project",
      gh_pages_build_type: "legacy",
      gh_pages_source_branch: "main",
      gh_pages_source_path: "/",
      has_projects: false,
      has_wiki: false,
      homepage: "https://eclipse-inception.github.io/",
      web_commit_signoff_required: false,
      rulesets: [
        orgs.newRepoRuleset('Main branch protection') {
          bypass_actors+: [
            "@eclipse-inception/technology-inception-project-leads"
          ],
          include_refs+: [
            "~DEFAULT_BRANCH"
          ],
          required_pull_request+: {
            required_approving_review_count: 0,
          },
          required_status_checks: null,
        },
      ],
      environments: [
        orgs.newEnvironment('github-pages') {
        },
      ],
    },
    orgs.newRepo('inception') {
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: false,
      dependabot_security_updates_enabled: true,
      description: "INCEpTION provides a semantic annotation platform offering intelligent annotation assistance and knowledge management.",
      has_discussions: true,
      has_wiki: false,
      homepage: "https://eclipse-inception.github.io",
      private_vulnerability_reporting_enabled: true,
      topics+: [
        "active-learning",
        "annotation-editor",
        "annotation-suggestions",
        "annotation-tool",
        "entity-linking",
        "java",
        "knowledge-base",
        "machine-learning",
        "sparql",
        "uima"
      ],
      web_commit_signoff_required: false,
      secrets: [
        orgs.newRepoSecret('UKP_MAVEN_TOKEN') {
          value: "********",
        },
        orgs.newRepoSecret('UKP_MAVEN_USER') {
          value: "********",
        },
      ],
      workflows+: {
        allow_action_patterns+: [
          "mikepenz/action-junit-report@*",
          "stcarolas/setup-maven@*",
          "step-security/harden-runner@*"
        ],
        allow_verified_creator_actions: false,
        allowed_actions: "selected",
      },
      rulesets: [
        orgs.newRepoRuleset('Main and release branch protections') {
          allows_creations: true,
          bypass_actors+: [
            "@eclipse-inception/technology-inception-project-leads"
          ],
          include_refs+: [
            "refs/heads/release/**/*",
            "~DEFAULT_BRANCH"
          ],
          required_pull_request+: {
            required_approving_review_count: 0,
          },
          required_status_checks+: {
            status_checks+: [
              "15368:build (ubuntu-24.04-arm, 25)"
            ],
            strict: true,
          },
        },
        orgs.newRepoRuleset('Prevent pushing local branches') {
          allows_deletions: true,
          allows_updates: false,
          include_refs+: [
            "refs/heads/local/**/*"
          ],
          required_pull_request: null,
          required_status_checks: null,
        },
      ],
      environments: [
        orgs.newEnvironment('copilot') {
        },
      ],
    },
  ],
} + {
  # snippet added due to 'https://github.com/eclipsefdn/otterdog-configs/blob/main/blueprints/add-dot-github-repo.yml'
  _repositories+:: [
    orgs.newRepo('.github')
  ],
}
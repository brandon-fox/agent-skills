Feature: Repo rules enforced by pre-commit

  Scenario: No leaks in any file
    Given any file in the working tree other than overlay files
    When pre-commit runs gitleaks with .gitleaks.toml
    Then it fails on secrets, local paths, private claude.ai links, document ids or personal emails
    And with the private overlay's .gitleaks.local.toml it also fails on user, machine or employer names

  Scenario: No personal email anywhere
    Given any staged file
    Then it fails on an email address other than the GitHub noreply address

  Scenario: Actions pinned to commit SHAs
    Given a workflow under .github/workflows
    When a uses: line references anything but a commit SHA
    Then zizmor's unpinned-uses audit fails pre-commit

  Scenario: Noreply authorship
    Given the local git user.email or any commit in history
    When it is not the brandon-fox noreply address or GitHub's web-flow address
    Then pre-commit fails

  Scenario: CI is pre-commit
    Given a push or pull request
    Then CI runs pre-commit run --all-files and nothing else

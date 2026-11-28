Feature: Repo rules enforced by pre-commit

  Scenario: No leaks outside skills
    Given a staged file outside skills/
    When pre-commit runs
    Then it fails on local paths, user or machine names, personal emails or employer names

  Scenario: No personal email anywhere
    Given any staged file
    Then it fails on an email address other than the GitHub noreply address

  Scenario: Actions pinned to commit SHAs
    Given a workflow under .github/workflows
    When a uses: line references anything but a 40-character commit SHA
    Then pre-commit fails

  Scenario: Noreply authorship
    Given the local git user.email or any commit in history
    When it is not the brandon-fox noreply address or GitHub's web-flow address
    Then pre-commit fails

  Scenario: CI is pre-commit
    Given a push or pull request
    Then CI runs pre-commit run --all-files and nothing else

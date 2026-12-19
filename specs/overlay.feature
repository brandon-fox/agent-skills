Feature: Public base with a private overlay

  Scenario: Public skill without local values
    Given a public skill that uses a <placeholder>
    And no references/local.md in its folder
    When an agent runs the skill
    Then it asks for the value instead of guessing

  Scenario: Private install fills the values
    Given the private repo adds skills/<name>/references/local.md
    When an agent runs the skill from the private install
    Then it reads the value from references/local.md

  Scenario: Overlay never conflicts
    Given the private repo only adds files the public repo ignores
    When the private repo merges public main
    Then the merge applies cleanly

  Scenario: Personal values cannot reach the public repo
    Given a file with a local path, private link, document id or non-noreply email
    When pre-commit runs in either repo
    Then the leak guard fails
    And in the private repo it also fails on any .gitleaks.local.toml rule match outside overlay files

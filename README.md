# Shared Codex Skills

This directory is a portable skill library. Each immediate subdirectory that
contains a `SKILL.md` is one Codex skill.

## Add this library on another device

1. Clone the repository to a convenient location, for example `D:\skills`.
2. In PowerShell, run `powershell -ExecutionPolicy Bypass -File .\install-skills.ps1`
   from the cloned directory.
3. Start a new Codex turn. Codex discovers skills from `%USERPROFILE%\.codex\skills`.

The installer copies skill folders; it does not delete any locally installed
skills that are absent from the repository.

## Update workflow

Edit a skill in this repository, then run `git add`, `git commit`, and `git
push`. On another device, run `git pull` and then `install-skills.ps1`.

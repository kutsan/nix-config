# AGENTS.md

The exceptions to these rules are listed in [docs/known-gaps.md](docs/known-gaps.md). Read it before treating one as a mistake, and update it when a change adds or removes one.

## Declarative

- Write a program as a home-manager module. Add a system module only for what needs the system: login shells, system services, privileged setup and apps installed system-wide.
- Declare state as a value. Use a script only when no option can express it, and make it safe to run twice.
- Own a managed value whole: a merge replaces the key, and a list is declared in full.
- Set only values that differ from the defaults of the installed version.

## Reproducible

- Keep the configuration machine-neutral. A host can run on several machines, so nothing names a model, chip, year or user id.
- Pin everything fetched to a hash or digest, never to a moving tag or branch.
- Take the tools the repo's own tooling uses from the flake.
- Hand a secret to a program as a file path read at run time, never as a value in Nix.

## Checked

- Make a typo fail evaluation with a message, even when that takes more lines.
- Check a generated config in the module's `home.checks` when the program or its schema can judge it and a mistake would otherwise stay silent or surface late.
- Add a check only where CI can run it.

## Consistent

- Follow the pattern the repo already uses. Change it everywhere or nowhere.
- Use long flags in commands written into the repo, where the program has them.
- Name the code and the reason in every suppressed diagnostic.

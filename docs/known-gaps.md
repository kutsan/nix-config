# Known Gaps

Everything is declared in Nix, pinned, checked at a switch and rolled back with its generation, except what's listed here.

## Not Declared

Nix can't declare these, so they run as scripts or by hand:

- The login shell is set by a script, since the system only sets it for users it manages.
- The personal fonts are decrypted during the switch.
- The keyboard layouts are copied, since linked ones are ignored.
- The keyboard firmware source is copied, since its build tool writes into its own folder.
- The editor's and the shell's caches are cleared, since they don't notice files replaced at a switch.
- Some apps get one setting from Nix and write the rest of their config themselves.
- The installation and the manual setup tasks are done by hand.

## Not Reproducible

- What a program downloads at first use comes at its latest version: editor extensions, sandbox plugins, toolchains and app store apps.
- Vendors can remove old downloads, so an old revision may no longer build.
- A vendor that replaces a download in place breaks its hash once a new release is out.
- Uncommitted changes can be built, and their generation is marked as dirty.

## Not Checked

A switch doesn't catch a mistake in these:

- the config of a program that can't judge its own
- the config of a program whose validator can't run in a build
- the font family names, since the personal fonts stay encrypted until the switch
- the other hosts' evaluation, which only the flake check and CI cover

## Not Rolled Back

- Apps that update themselves are copied once, so a rollback or a removal leaves the newer app in place.
- System settings are only written, never removed, so a removed setting keeps its last value. The firewall and key mapping behave the same.
- Backup exclusions stay once set.
- A removed feature leaves behind what it wrote: app data, the keyboard layouts, the personal fonts, settings merged into an app's config and the login shell.
- Nothing deletes old generations yet, so disk use grows.

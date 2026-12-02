---
name: vscp-release
description: Make a vscp-classes release - version the Unreleased changes in README_CHANGES.md, tag, create the GitHub release, regenerate and distribute the output with dowork.sh, and add the release to the VSCP-releases wiki page.
disable-model-invocation: true
---

# vscp-classes release

Work from the repo root unless a step says otherwise. Stop and report if any
check fails; do not work around it.

## 1. Pre-flight

- On `master`, working tree clean apart from `.codacy/` (never commit it),
  up to date with `origin/master` (`git pull --ff-only`).
- `README_CHANGES.md` has at least one entry under `## Unreleased`. If it is
  empty, compare with `git log <last tag>..HEAD` and ask the user whether to
  add the missing entries before going on.
- Consistency check and tests pass:
  ```bash
  cd editor
  python3 -c "from model import Repository; print(Repository('../classes').check())"   # must print []
  python3 -m unittest discover -s .
  ```

## 2. Version

The version is `v` + the current local time as `%Y%m%d%H%M%S%f`
(e.g. `v20261201122845716474`):

```bash
python3 -c "import datetime; print('v' + datetime.datetime.now().strftime('%Y%m%d%H%M%S%f'))"
```

Short date for the changelog heading: `%y-%m-%d` (e.g. `26-12-01`).
Wiki date: `%y%m%d` (e.g. `261201`).

## 3. Changelog, commit, tag, GitHub release

1. In `README_CHANGES.md`, keep `## Unreleased` and insert directly below it,
   above the entries:
   ```
   ## <version>   <yy-mm-dd>
   ```
   (three spaces before the date, a blank line after.)
2. Commit only that file: `Prepare <version> release`, then `git push`.
3. Tag and push: `git tag <version> && git push origin <version>`.
4. Release notes = the entries of the new section (without its heading):
   ```bash
   gh release create <version> --title "Version <version>" --notes-file <notes>
   ```
   Write the notes file in the session scratchpad.

## 4. Regenerate and distribute (user runs this)

`dowork.sh` uploads to vscp.org by FTP and needs credentials. Do not run it
and do not ask for the password. Ask the user to run it in the session:

```
! cd script && ./dowork.sh <ftp-host> <user> <password>
```

Then, from its output:
- If the stale-page report lists pages in `../vscp-doc-spec`, show them and
  ask before deleting anything.
- For each sibling repo it updated (`../vscp`, `../vscp-firmware`,
  `../vscp-doc-spec`, `../vscp-js`, `../node-vscp-class`, `../node-vscp-type`,
  `../pyvscpclasses`, `../pyvscptypes`), show `git status --short`. Offer to
  commit them with the message `Update class/type definitions from
  vscp-classes <version>`. Do not commit `.codacy/` and do not push without
  the user's OK. Skip `../vscpworks` (deprecated).

## 5. Wiki

Add a row to the top of the current year's table in `VSCP-releases.md` of
https://github.com/grodansparadis/vscp.wiki.git (clone into the scratchpad):

```
| vscp-classes | <yymmdd> | <version> | https://github.com/grodansparadis/vscp-classes/releases/tag/<version> |
```

If the year has no section yet, add `## <year>` with the table header, above
the previous year. Commit `Add vscp-classes <version>` and push.

## 6. Report

Give the release URL, the wiki change, and which sibling repos were or still
need to be committed and pushed.

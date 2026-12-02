# vscp-classes

The source of truth for VSCP classes and event types. Every other VSCP
project gets its class/type constants, unit tables and event documentation
from files generated here.

## Layout

- `classes/` — the definitions: `class_<id>_<name>.xml` (class + its types,
  units, render templates), `<class>.md` (class description) and
  `<class>.<type>.md` (type description). `list_class.xml` lists the
  published classes.
- `script/` — the generators (`make_*.py`) and `dowork.sh`, which runs them
  all, copies the output into sibling repos and uploads it to vscp.org.
  Run them from inside `script/`: they use paths like `../generated`.
- `editor/` — web editor for the definitions (`python3 editor/app.py`);
  `editor/model.py` also holds the consistency check.
- `generated/` — generator output, git-ignored.

## Rules

- Change class/type information here, never in the generated copies.
  The class and type pages in `../vscp-doc-spec`, the headers in `../vscp`
  and `../vscp-firmware`, `../vscp-js`, `../node-vscp-class`,
  `../node-vscp-type`, `../pyvscpclasses` and `../pyvscptypes` are all
  overwritten by `dowork.sh`.
- Renaming a type token: keep the old one as `alternative-token` so the
  generated constants still define it.
- Measurement unit conversions must be linear (`a * {{{val}}} + b`), using only
  numbers, `+ - * /` and parentheses (no `^`, `pi` or functions). Give both
  `conversion` and `conversion0`; mark non-convertible units
  `convertible="false"`. See README.md.
- Links between descriptions use the doc-spec page names, e.g.
  `[CLASS1.INFORMATION, Type=9 (HEARTBEAT)](./class1.information.md#type9)`.
- Every change gets a line under **Unreleased** in `README_CHANGES.md`, in the
  same commit.
- Never commit `.codacy/`.
- `../vscpworks` is deprecated and archived: leave it out of cross-repo changes.

## Checking a change

```bash
cd editor
python3 -c "from model import Repository; print(Repository('../classes').check())"   # [] means no problems
python3 -m unittest discover -s .
```

To see generated output without uploading, run a single generator from
`script/`, e.g. `python3 make_c_type_header.py | less`.

## Releases

Use `/vscp-release`.

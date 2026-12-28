# Changes in vscp-classes

Every change that goes into a release is listed here, newest release first.
Add each change under **Unreleased** when it is made. When a release is
tagged, rename **Unreleased** to the version and date, and start a new
**Unreleased** section above it.

## Unreleased

- Docs: link to the documentation at the top of the README
## v20261218170655597183   26-12-18

- SQLite database (`make_sqlite_db.py`): single quotes in unit and render values are escaped, so a render template with quotes (CLASS1.ENERGY_STATUS price, `['kWh', 'MWh', ...]`) no longer stops `dowork.sh` with "near \"kWh\": syntax error"
- New class CLASS1.ENERGY_STATUS (108), with CLASS2.LEVEL1.ENERGY_STATUS (620): Type=1 Energy price (price, energy unit, decimals, ISO 4217 currency and the UTC period it applies to) and Type=2 Energy prices published (the day-ahead prices of a delivery day are known)
- New CLASS1.INFORMATION types for the moon: 89 Moonrise, 90 Moonset, 91 New moon, 92 First quarter moon, 93 Full moon and 94 Last quarter moon, with index, zone and subzone as the sun events (also in CLASS2.LEVEL1.INFORMATION).
- Generated JavaScript and Node.js class/type definitions now carry 2026 copyright years.
- Fixed download index links to match generated filenames, checksums and documentation upload locations.
- Stop on a documentation FTP upload failure and report the required `events/docs` directory instead of repeating errors for every page.
- Report the number and success percentage of attempted FTP uploads when `dowork.sh` exits, including on early failure.

## v20261201122845716474   26-12-01

- Removed duplicated unit listings from measurement and DATA type descriptions; preserved the removed markdown and XML comparisons in `classes/units-reference.md`. Generated unit tables mark unit IDs above 3 as available only in Level II.
- Generated documentation (make_docs.py): every type that defines units in the XML gets a "Units" table (unit code, name, description, symbol and the conversion expressions to/from unit 0) after its description, in the pages of all classes that use the type list (CLASS1.MEASUREMENT, CLASS1.DATA, their 32/64-bit, zone, string/float and Level II versions)
- dowork.sh reports class pages in vscp-doc-spec that are not generated any more (left behind when a class token is renamed), with the new script/report_stale_pages.sh, which can also be run alone
- Class descriptions linked to class2.protocol1.md, which does not exist; they link to [CLASS2.LEVEL1.PROTOCOL](class2.level1.protocol.md) (class 512, the GUID-first data format) now (43 classes)
- CLASS2.LEVEL1.WEATHERFORECAST=607: the description said it mirrors CLASS1.WEATHER; it mirrors CLASS1.WEATHER_FORECAST (class 95)
- Removed description files no class or event uses: 507.md and 540.md (old copies of 607.md and 552.md under wrong class numbers) and 1024.42.md (CLASS2.PROTOCOL has no type 42)

## v20261130113026991593   26-11-30
- dowork.sh: also copies vscp-class.h and vscp-type.h to the Arduino library in vscp-firmware (arduino/VscpFirmware/src), which the vscp-firmware Tests workflow checks against src/
- Added CLASS1.DATA=15, VSCP_TYPE_DATA_PARTS_PER_X=8, Persentage data (0-100)
- Added rpm to CLASS1.MEASUREMENT=10,VSCP_TYPE_MEASUREMENT_FREQUENCY=9 as unit=3
- CLASS1.DATA=15: PID terms PID-P (11), PID-I (12) and PID-D (13) are described (the current P, I and D parts of the controller output), PID gains added as PID-Kp (15), PID-Ki (16) and PID-Kd (17), and PID-Setpoint (18), PID-Process value (19) and PID-Error (20); type 14 is reserved (VSCP_TYPE_DATA_RESERVED14)
- Tokens: fixed spelling of VSCP_TYPE_MEASUREMENT_CATALYTIC_ACTIVITY (type 27, was ACITIVITY) and VSCP_TYPE_MEASUREMENT_DOSE_EQUIVALENT (type 61, was EQVIVALENT), VSCP_TYPE_WEATHER_ARMAGEDDON (CLASS1.WEATHER type 51, was ARMAGEDON) and VSCP_TYPE_CONFIGURATION_RELOAD_ACK (CLASS1.CONFIGURATION type 11, was REALOD_ACK). The old tokens are kept as `alternative-token` and are still defined in the generated C, Python, JavaScript and Node.js constants (the type headers now output `alternative-token` of a type)
- Measurement units: reactive energy (type 65) has VArh as unit 2 (kVArh stays unit 0)
- C headers: copyright 2000-2026 (the prefix files said 2025 and made the generated headers go back a year); tokens VSCP_TYPE_PROTOCOL_START_BLOCK_ACK and VSCP_TYPE_PROTOCOL_BLOCK_CHUNK_ACK without a trailing space
- CLASS1.DATA=15, VSCP_TYPE_DATA_RELATIVE_STRENGTH=4: units are defined in the XML (they were only in the description): Integer (0), dB (1), dBV (2), new dBm (3, was undefined) and new dBu (4, Level II only)
- The JSON, XML and SQLite output (make_json.py, make_xml.py, make_sqlite_db.py) give the units of every class that defines them, not only of the measurement classes; CLASS1.DATA (15) and CLASS2.LEVEL1.DATA (527) units are now included. A unit without a symbol gives an empty symbol (the generators stopped with an error before)
- Unit symbols without trailing spaces (molar and mass concentration in class 10, parts per X in class 15); fixed unit descriptions Horsepower Metric (type 14), Litres per second (type 36) and apparent power (type 63)
- Measurement units: specific acoustic impedance (type 40, was named Sound impedance) has the unit rayl, Pa·s/m (was Pa·s/m³, the unit of type 41); type 41 symbol without spaces
- Measurement units: spectral radiance (type 56) and spectral irradiance (type 57) units 0-2 fixed: per nanometre (0), per square metre per metre (1, convertible, factor 1e9) and per hertz (2); irradiance has no steradian; ASCII symbols are ASCII
- Measurement units: fixed names and symbols: tension (type 34) newton per meter (was newton meter), voltage (type 16) volt (was voltage), gauss G (was Gs), gray Gy, sievert Sv and hertz Hz (were lowercase)
- Measurement descriptions: knot (speed, unit 3), rpm (frequency, unit 3), mol/L, unit numbers for latitude and litres per second, symbols A/m and T (were H and B), gauss (G), per-unit "Level II only" for units 4 and up (pressure, volume)
- Measurement descriptions: the list of Level I measurement classes links class 14 to CLASS1.MEASUREMENTX4 (was X3); CLASS2.MEASUREMENT_STR/FLOAT: types >= 1280 (was 1270) are Level II only
- Editor: classes are coloured by VSCP level (Level I amber, Level I over Level II teal, Level II violet) in the class list, the open class and its events; the header shows the three levels as a stripe
- Measurement units: units that can not be converted are marked `convertible="false"` (date/time formats, latitude, ppm/percent of molar concentration, the spectral radiance/irradiance per metre and per hertz units). The JSON, XML and SQLite output give `convertible` (new last column in the SQLite `vscp_unit` table)
- New `make_vscphelper_units.py`: makes the measurement unit table `vscp-units.h` (scale and offset for each unit, checked to be linear and exact) and, with `json`, `vscp-units.json` with the conversion expressions. Run by `dowork.sh` (copied to vscp/src/vscp/common) and the editor
- The generated JSON/JSONP (make_json.py) and XML (make_xml.py) give both conversions of each measurement unit: `conversion0` (unit to unit 0) and `conversion` (unit 0 to unit); before, only `conversion` was given. A missing conversion is given as `{{{val}}}` (was `val`)
- Measurement units (class 10): every unit now has both conversions, as plain JavaScript/math.js expressions (no `^`, `pi` or `×`). `conversion` converts a unit 0 value to the unit and `conversion0` a value in the unit to unit 0 (README updated; it described `conversion` the other way round). Fixed: wrong direction for Fahrenheit (temperature), milliseconds, curie, litre/millilitre/decilitre/centilitre, mol per litre and röntgen; syntax errors for rutherford and gauss; Oersted factor (79.58, was 79.77); added the missing litres per second conversion and all the missing inverse conversions
- Measurement units: reactive power (type 64) MVAr is unit 2 (it had the same id as kVAr, unit 1); kVAr (1) and MVAr (2) are documented
- Measurement units: dynamic viscosity (type 39) poiseuille is unit 1 and poise unit 2, as in the specification (they were swapped); the poiseuille symbol is Pl (was PI)
- Measurement units: molar concentration (type 45) has the units mol/l (1), ppm (2) and percent (3); ppm and percent were only in the description, as units 1 and 2
- Measurement descriptions list all units: rutherford (radioactivity, unit 2), atm, torr, at and cmH2O (pressure, units 3-6, 4-6 Level II only), MVArh (reactive energy, unit 1)
- Measurement units: fixed names and symbols: bar and psi had the symbol Pa, farad C (now F), tesla A (now T), luminous flux unit 0 was named Ampere with symbol Φv (now lumen, lm), pressure unit 6 was named at (now cmH2O), MVArh had the symbol kVArh
- Class 1080 (Timed weather forecast): fixed invalid XML and the name, renamed the file to class_1080_timed_weather_forecast.xml, has the same events as CLASS1.WEATHER_FORECAST (events="class_90_weather.xml", as class 95 itself uses them) and is published (added to list_class.xml)
- Class 15 (data), signal quality units: conversions are `{{{val}}}` (were `val`)
- New web editor (`python3 editor/app.py`, Python standard library only) for the class definitions: edit classes and their descriptions, create and delete classes (with own events or the events of another class), edit, add, copy and delete events with their XML content and descriptions, check the files for problems, run the generators to `generated/` and `dowork.sh`, and see the git changes. Edits keep the rest of each file unchanged. See editor/README.md
- Fixed link (b07b694)

## v20250119171800 - 2025-01-19

- Added bootloader abort functionality (a496dd2)

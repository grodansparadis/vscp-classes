# Unit information removed from type descriptions

The type-description files listed below previously repeated unit details. Those details are retained here for comparison; the XML definitions are authoritative. XML conversion expressions are reproduced as written.

For every XML unit with an ID greater than 3, the availability field marks it **Only available in Level II**.

## CLASS1.MEASUREMENT, type 2: Length/Distance

Removed from `10.2.md`:

```text
**Default unit:** Meter.
```

XML comparison:
- ID: 0; Name: Meter; Symbol: m; Description: Meter.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 3: Mass

Removed from `10.3.md`:

```text
**Default unit:** Kilogram.
```

XML comparison:
- ID: 0; Name: Kilogram; Symbol: kg; Description: Kilogram.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 4: Time

Removed from `10.4.md`:

```text
**Default unit:** Seconds.
**Opt. unit:** (1) Milliseconds. Absolute: (2) y-y-m-d-h-m-s (binary). String: (3) "HHMMSS".
```

XML comparison:
- ID: 0; Name: Seconds; Symbol: s; Description: Time in seconds.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: Milliseconds; Symbol: ms; Description: Time in milliseconds.; Conversion to unit 0: `{{{val}}}/1000`; Conversion from unit 0: `{{{val}}}*1000`; Availability: **Level I and Level II**
- ID: 2; Name: yymdhms; Symbol: (none); Description: Date.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`
- ID: 3; Name: HHMMSS; Symbol: (none); Description: Time.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`

## CLASS1.MEASUREMENT, type 5: Electric Current

Removed from `10.5.md`:

```text
**Default unit:** Ampere.
```

XML comparison:
- ID: 0; Name: Ampere; Symbol: A; Description: Ampere; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 6: Temperature

Removed from `10.6.md`:

```text
**Default unit:** Kelvin.
**Opt. unit:** Degree Celsius (1), Fahrenheit (2)
```

XML comparison:
- ID: 0; Name: Kelvin; Symbol: K; Description: Degrees Kelvin; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: Celsius; Symbol: °C; Description: Degrees Celsius; Conversion to unit 0: `{{{val}}} + 273.15`; Conversion from unit 0: `{{{val}}} - 273.15`; Availability: **Level I and Level II**
- ID: 2; Name: Fahrenheit; Symbol: °F; Description: Degrees Fahrenheit; Conversion to unit 0: `({{{val}}} + 459.67) * 5/9`; Conversion from unit 0: `{{{val}}} * 9/5 - 459.67`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 7: Amount of substance

Removed from `10.7.md`:

```text
**Default unit:** Mole.
```

XML comparison:
- ID: 0; Name: mole; Symbol: mol; Description: Amount of substance in mole; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 8: Luminous Intensity (Intensity of light)

Removed from `10.8.md`:

```text
**Default unit:** Candela.
```

XML comparison:
- ID: 0; Name: candela; Symbol: cd; Description: Candela; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 9: Frequency

Removed from `10.9.md`:

```text
**Default unit:** Hertz.
**Opt. unit:** rpm (revolutions per minute) (3)
```

XML comparison:
- ID: 0; Name: hertz; Symbol: Hz; Description: Hertz; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 3; Name: rpm; Symbol: rpm; Description: Revolutions per minute; Conversion to unit 0: `{{{val}}}/60`; Conversion from unit 0: `{{{val}}}*60`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 10: Radioactivity and other random events

Removed from `10.10.md`:

```text
**Default unit:** becquerel.
**Optional unit:** curie (1), rutherford (2)
```

XML comparison:
- ID: 0; Name: becquerel; Symbol: Bq; Description: Becquerel; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: curie; Symbol: Ci; Description: Curie; Conversion to unit 0: `{{{val}}}*3.7e10`; Conversion from unit 0: `{{{val}}}/3.7e10`; Availability: **Level I and Level II**; XML comment: Derived from 37 GBq
- ID: 2; Name: rutherford; Symbol: Rd; Description: Rutherford; Conversion to unit 0: `{{{val}}}*1e6`; Conversion from unit 0: `{{{val}}}/1e6`; Availability: **Level I and Level II**; XML comment: Derived from 37 GBq

## CLASS1.MEASUREMENT, type 11: Force

Removed from `10.11.md`:

```text
**Default unit:** newton.
```

XML comparison:
- ID: 0; Name: newton; Symbol: N; Description: Newton; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: Derived from kg * m * s^⁻2

## CLASS1.MEASUREMENT, type 12: Pressure

Removed from `10.12.md`:

```text
**Default unit:** pascal.
**Opt. unit:** bar (1), psi (2), atm (standard atmosphere) (3), torr (4, Level II only), at (technical atmosphere) (5, Level II only), cmH2O (centimetre of water) (6, Level II only)
```

XML comparison:
- ID: 0; Name: pascal; Symbol: Pa; Description: Pascal; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: N/m2, Derived from kg/(m·s^2) or J/m^3
- ID: 1; Name: bar; Symbol: bar; Description: Bar; Conversion to unit 0: `{{{val}}}*1e5`; Conversion from unit 0: `{{{val}}}/1e5`; Availability: **Level I and Level II**
- ID: 2; Name: psi; Symbol: psi; Description: Psi; Conversion to unit 0: `{{{val}}}*6894.757293168`; Conversion from unit 0: `{{{val}}}/6894.757293168`; Availability: **Level I and Level II**
- ID: 3; Name: atm; Symbol: atm; Description: Standard atmosphere; Conversion to unit 0: `{{{val}}}*101325`; Conversion from unit 0: `{{{val}}}/101325`; Availability: **Level I and Level II**
- ID: 4; Name: torr; Symbol: torr; Description: Torr; Conversion to unit 0: `{{{val}}}*133.322368421`; Conversion from unit 0: `{{{val}}}/133.322368421`; Availability: **Only available in Level II**; XML comment: [Torr]≈[mmHg]
- ID: 5; Name: at; Symbol: at; Description: Technical atmosphere; Conversion to unit 0: `{{{val}}}*98066.5`; Conversion from unit 0: `{{{val}}}/98066.5`; Availability: **Only available in Level II**
- ID: 6; Name: cmH2O; Symbol: cmH2O; Description: Centimeters of water column; Conversion to unit 0: `{{{val}}}*98.0665`; Conversion from unit 0: `{{{val}}}/98.0665`; Availability: **Only available in Level II**

## CLASS1.MEASUREMENT, type 13: Energy

Removed from `10.13.md`:

```text
**Default unit:** Joule.
**Optional unit:** kWh (1)
**Optional unit:** Wh (2)
**Optional unit:** eV (electron volts) (3)
```

XML comparison:
- ID: 0; Name: joule; Symbol: J; Description: Joule; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: Derived from N*m
- ID: 1; Name: kwh; Symbol: kWh; Description: Kilowatt-hour; Conversion to unit 0: `{{{val}}}*3600000`; Conversion from unit 0: `{{{val}}}/3600000`; Availability: **Level I and Level II**
- ID: 2; Name: wh; Symbol: Wh; Description: watt-hour; Conversion to unit 0: `{{{val}}}*3600`; Conversion from unit 0: `{{{val}}}/3600`; Availability: **Level I and Level II**
- ID: 3; Name: eV; Symbol: eV; Description: electron Volt; Conversion to unit 0: `{{{val}}}*1.602176634e-19`; Conversion from unit 0: `{{{val}}}/1.602176634e-19`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 14: Power

Removed from `10.14.md`:

```text
**Default unit:** watt.
**Optional unit:** Horse power Metric (1).
**Optional unit:** Horse power Imperial (2).
```

XML comparison:
- ID: 0; Name: watt; Symbol: W; Description: Watt; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: Horsepower Metric; Symbol: cv; Description: Horsepower Metric; Conversion to unit 0: `{{{val}}}*735.49875`; Conversion from unit 0: `{{{val}}}/735.49875`; Availability: **Level I and Level II**; XML comment: DIN 66036 defines one metric horsepower as the power to raise a mass of 75 kilograms against the Earths gravitational force over a distance of one metre in one second
- ID: 2; Name: Horsepower Imperial; Symbol: hp; Description: Horsepower Imperial; Conversion to unit 0: `{{{val}}}*745.69987158227`; Conversion from unit 0: `{{{val}}}/745.69987158227`; Availability: **Level I and Level II**; XML comment: One horsepower equals 33,000 foot-pounds of work per minute

## CLASS1.MEASUREMENT, type 15: Electrical Charge

Removed from `10.15.md`:

```text
**Default unit:** coulomb.
```

XML comparison:
- ID: 0; Name: coulomb; Symbol: C; Description: Coulomb; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: 1C = 1A * 1s

## CLASS1.MEASUREMENT, type 16: Electrical Potential (Voltage)

Removed from `10.16.md`:

```text
**Default unit:** volt.
```

XML comparison:
- ID: 0; Name: volt; Symbol: V; Description: Volt; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: V = kg⋅m2⋅A−1⋅s−3

## CLASS1.MEASUREMENT, type 17: Electrical Capacitance

Removed from `10.17.md`:

```text
**Default unit:** farad (F).
```

XML comparison:
- ID: 0; Name: farad; Symbol: F; Description: Farad; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: F = A2 s4 kg−1 m−2

## CLASS1.MEASUREMENT, type 18: Electrical Resistance

Removed from `10.18.md`:

```text
**Default unit:** ohm (Ω).
```

XML comparison:
- ID: 0; Name: ohm; Symbol: Ω; Description: Ohm; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: W*A-2

## CLASS1.MEASUREMENT, type 19: Electrical Conductance

Removed from `10.19.md`:

```text
**Default unit:** siemens.
```

XML comparison:
- ID: 0; Name: siemens; Symbol: S; Description: Siemens; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 20: Magnetic Field Strength

Removed from `10.20.md`:

```text
**Default unit:** ampere per metre (A/m).
**Optional units:** Oersted (Oe) (1)
```

XML comparison:
- ID: 0; Name: ampere per meter; Symbol: A/m; Description: Ampere per meter; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: 1kA/m=12.54Oe
- ID: 1; Name: Oersted; Symbol: oe; Description: Oersted; Conversion to unit 0: `{{{val}}}*1000/(4*3.141592653589793)`; Conversion from unit 0: `{{{val}}}*4*3.141592653589793/1000`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 21: Magnetic Flux

Removed from `10.21.md`:

```text
**Default unit:** weber (Wb).
```

XML comparison:
- ID: 0; Name: weber; Symbol: Wb; Description: Weber (B); Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: kg⋅m2⋅s−2⋅A−1, A flux density of 1 Wb/m2 is 1 tesla

## CLASS1.MEASUREMENT, type 22: Magnetic Flux Density

Removed from `10.22.md`:

```text
**Default unit:** tesla (T).
**Optional unit:** gauss (G) (1)
```

XML comparison:
- ID: 0; Name: tesla; Symbol: T; Description: Tesla (B); Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: kilogram per second2 per ampere
- ID: 1; Name: gauss; Symbol: G; Description: Gauss; Conversion to unit 0: `{{{val}}}*1e-4`; Conversion from unit 0: `{{{val}}}*1e4`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 23: Inductance

Removed from `10.23.md`:

```text
**Default unit:** henry (H).
```

XML comparison:
- ID: 0; Name: henry; Symbol: H; Description: Henry; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 24: Luminous Flux

Removed from `10.24.md`:

```text
**Default unit:** Lumen (lm= cd * sr)
```

XML comparison:
- ID: 0; Name: lumen; Symbol: lm; Description: Lumen; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 25: Illuminance

Removed from `10.25.md`:

```text
**Default unit:** lux (lx) ( lx = lm / m² )
```

XML comparison:
- ID: 0; Name: lux; Symbol: lx; Description: Lux; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 26: Radiation dose (absorbed)

Removed from `10.26.md`:

```text
**Default unit:** gray (Gy).
```

XML comparison:
- ID: 0; Name: gray; Symbol: Gy; Description: Gray; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: Absorbed dose

## CLASS1.MEASUREMENT, type 27: Catalytic activity

Removed from `10.27.md`:

```text
**Default unit:** katal (kat).
```

XML comparison:
- ID: 0; Name: katal; Symbol: kat; Description: Katal; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: mol/s

## CLASS1.MEASUREMENT, type 28: Volume

Removed from `10.28.md`:

```text
**Default unit:** cubic meter (m³)
**Opt. unit:** Liter (dm³) (1), millilitre (cm³) (2) , decilitre (100 cm³) (3), centilitre (10 cm³) (4, Level II only)
```

XML comparison:
- ID: 0; Name: cubic meter; Symbol: m³; Description: Cubic meter; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: litre; Symbol: dm³; Description: Litre; Conversion to unit 0: `{{{val}}}/1e3`; Conversion from unit 0: `{{{val}}}*1e3`; Availability: **Level I and Level II**
- ID: 2; Name: millilitre; Symbol: cm³; Description: Millilitre; Conversion to unit 0: `{{{val}}}/1e6`; Conversion from unit 0: `{{{val}}}*1e6`; Availability: **Level I and Level II**
- ID: 3; Name: decilitre; Symbol: dl; Description: Decilitre; Conversion to unit 0: `{{{val}}}/1e4`; Conversion from unit 0: `{{{val}}}*1e4`; Availability: **Level I and Level II**
- ID: 4; Name: centilitre; Symbol: cl; Description: Centilitre; Conversion to unit 0: `{{{val}}}/1e5`; Conversion from unit 0: `{{{val}}}*1e5`; Availability: **Only available in Level II**

## CLASS1.MEASUREMENT, type 29: Sound intensity

Removed from `10.29.md`:

```text
**Default unit:** W/m2, watt per square meter.
```

XML comparison:
- ID: 0; Name: watt per square meter; Symbol: W/m²; Description: watt per square meter; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 30: Angle, direction or similar

Removed from `10.30.md`:

```text
* **Default unit:** radian (rad) (Plane angles).
* **Opt Unit:** degree (1).
* **Opt Unit:** arcminute (2).
* **Opt Unit:** arcseconds (3).
```

XML comparison:
- ID: 0; Name: radian; Symbol: rad; Description: Radian; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: degree; Symbol: °; Description: Degree; Conversion to unit 0: `{{{val}}}*3.141592653589793/180`; Conversion from unit 0: `{{{val}}}*180/3.141592653589793`; Availability: **Level I and Level II**
- ID: 2; Name: arcminute; Symbol: arcmin; Description: Arcminute; Conversion to unit 0: `{{{val}}}*3.141592653589793/10800`; Conversion from unit 0: `{{{val}}}*10800/3.141592653589793`; Availability: **Level I and Level II**
- ID: 3; Name: arcsecond; Symbol: arcsec; Description: Arcsecond; Conversion to unit 0: `{{{val}}}*3.141592653589793/648000`; Conversion from unit 0: `{{{val}}}*648000/3.141592653589793`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 31: Position WGS 84

Removed from `10.31.md`:

```text
**Default unit:** Longitude.
**Opt. unit:** Latitude (1).
```

XML comparison:
- ID: 0; Name: Longitude; Symbol: long; Description: Longitude; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: Latitude; Symbol: lat; Description: Latitude; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`

## CLASS1.MEASUREMENT, type 32: Speed

Removed from `10.32.md`:

```text
**Default unit:** Meters per second.
**Optional unit:** Kilometers per hour (1)
**Optional unit:** Miles per hour (2)
**Optional unit:** Knot (kt) (3)
```

XML comparison:
- ID: 0; Name: meter per second; Symbol: m/s; Description: Meters per second; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: kilometers per hour; Symbol: km/h; Description: Kilometers per hour; Conversion to unit 0: `{{{val}}}/3.6`; Conversion from unit 0: `{{{val}}}*3.6`; Availability: **Level I and Level II**
- ID: 2; Name: miles per hour; Symbol: mph; Description: Miles per hour; Conversion to unit 0: `{{{val}}}*0.44704`; Conversion from unit 0: `{{{val}}}/0.44704`; Availability: **Level I and Level II**
- ID: 3; Name: knot; Symbol: kt; Description: International nautical mile per hour [1 kt = 1 INM/h]; Conversion to unit 0: `{{{val}}}*1852/3600`; Conversion from unit 0: `{{{val}}}*3600/1852`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 33: Acceleration

Removed from `10.33.md`:

```text
**Default unit:** Metre per second squared (m/s²).
```

XML comparison:
- ID: 0; Name: Metre per second squared; Symbol: m/s²; Description: Metre per second squared; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 34: Tension

Removed from `10.34.md`:

```text
**Default unit:** N/m.
```

XML comparison:
- ID: 0; Name: newton per meter; Symbol: N/m; Description: Newton per meter; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 35: Damp/moist (Hygrometer reading)

Removed from `10.35.md`:

```text
**Default unit:** Relative percentage 0-100%.
```

XML comparison:
- ID: 0; Name: relative humidity (0-100%); Symbol: %; Description: Relative humidity (0-100%); Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 36: Flow

Removed from `10.36.md`:

```text
**Default unit:** Cubic meters/second.
**Opt. unit:** Liters/Second (1).
```

XML comparison:
- ID: 0; Name: cubic meters per second; Symbol: m³/s; Description: Cubic meters per second; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: litres per second; Symbol: dm³/s; Description: Litres per second; Conversion to unit 0: `{{{val}}}/1000`; Conversion from unit 0: `{{{val}}}*1000`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 37: Thermal resistance

Removed from `10.37.md`:

```text
**Default unit:** Thermal ohm K/W.
```

XML comparison:
- ID: 0; Name: kelvins per watt; Symbol: K/W; Description: Kelvins per watt; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 38: Refractive (optical) power

Removed from `10.38.md`:

```text
**Default unit:** dioptre (dpt) m-1.
```

XML comparison:
- ID: 0; Name: refractive (optical) power; Symbol: dpt; Description: Refractive (optical) power; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 39: Dynamic viscosity

Removed from `10.39.md`:

```text
**Default unit:**  pascal second
**optional units** poiseuille (Pl) = 1, poise (P) = 2
```

XML comparison:
- ID: 0; Name: pascal second; Symbol: Pa s; Description: Pascal second; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: poiseuille; Symbol: Pl; Description: Poiseuille; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 2; Name: poise; Symbol: P; Description: poise; Conversion to unit 0: `{{{val}}}/10`; Conversion from unit 0: `{{{val}}}*10`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 40: Specific acoustic impedance

Removed from `10.40.md`:

```text
**Default unit:** rayl (Pa·s/m)
```

XML comparison:
- ID: 0; Name: rayl; Symbol: Pa·s/m; Description: Rayl (pascal second per metre); Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 41: Sound resistance

Removed from `10.41.md`:

```text
**Default unit:** Acoustic ohm Pa · s/ m³.
```

XML comparison:
- ID: 0; Name: acoustic ohm; Symbol: Pa·s/m³; Description: Acoustic ohm; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 42: Electric elastance

Removed from `10.42.md`:

```text
**Default unit:** daraf (F-1).
```

XML comparison:
- ID: 0; Name: reciprocal farad (daraf); Symbol: 1/F; Description: Reciprocal farad (daraf); Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 43: Luminous energy

Removed from `10.43.md`:

```text
**Default unit:** talbot ( tb = lm * s)
```

XML comparison:
- ID: 0; Name: talbot; Symbol: tb; Description: Talbot; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: lm · s

## CLASS1.MEASUREMENT, type 44: Luminance

Removed from `10.44.md`:

```text
**Default unit:** cd / m²) (non SI unit = nit)
```

XML comparison:
- ID: 0; Name: candela per square metre; Symbol: cd/m²; Description: Candela per square metre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 45: Chemical (molar) concentration

Removed from `10.45.md`:

```text
**Default unit:** mol/m3.
**Opt. unit:** mol/L (1), ppm (2), percent (3)
ppm and percent can not be converted to mol/m3 without knowing the substance.
```

XML comparison:
- ID: 0; Name: mol per cubic metre; Symbol: mol/m³; Description: Mol per cubic metre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: mol per litre; Symbol: mol/L; Description: Mol per litre; Conversion to unit 0: `{{{val}}}*1000`; Conversion from unit 0: `{{{val}}}/1000`; Availability: **Level I and Level II**
- ID: 2; Name: ppm; Symbol: ppm; Description: Parts per million; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`
- ID: 3; Name: percent; Symbol: %; Description: Percent; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`

## CLASS1.MEASUREMENT, type 46: Chemical (mass) concentration

Removed from `10.46.md`:

```text
**Default unit:** kg/m3.
```

XML comparison:
- ID: 0; Name: kilogram per cubic metre; Symbol: kg/m³; Description: Kilogram per cubic metre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 49: Dew Point

Removed from `10.49.md`:

```text
**Default unit:** Kelvin.
**Opt. unit:** Degree Celsius (1), Fahrenheit (2)
```

XML comparison:
- ID: 0; Name: kelvin; Symbol: K; Description: Degrees Kelvin; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: celsius; Symbol: °C; Description: Degrees Celsius; Conversion to unit 0: `{{{val}}} + 273.15`; Conversion from unit 0: `{{{val}}} - 273.15`; Availability: **Level I and Level II**
- ID: 2; Name: fahrenheit; Symbol: °F; Description: Degrees Fahrenheit; Conversion to unit 0: `({{{val}}} + 459.67) * 5/9`; Conversion from unit 0: `{{{val}}} * 9/5 - 459.67`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 50: Relative Level

Removed from `10.50.md`:

```text
**Default unit:** Relative value.
```

XML comparison:
- ID: 0; Name: relative value; Symbol: relative; Description: relative; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 51: Altitude

Removed from `10.51.md`:

```text
**Default unit:** Meter.
**Opt. unit:** Feet(1), inches (2)
```

XML comparison:
- ID: 0; Name: meter; Symbol: m; Description: meter; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: feet; Symbol: ft; Description: Feet; Conversion to unit 0: `{{{val}}}*0.3048`; Conversion from unit 0: `{{{val}}}/0.3048`; Availability: **Level I and Level II**
- ID: 2; Name: inch; Symbol: in; Description: Inch; Conversion to unit 0: `{{{val}}}*0.0254`; Conversion from unit 0: `{{{val}}}/0.0254`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 52: Area

Removed from `10.52.md`:

```text
**Default unit:** square meter (m²)
**Opt unit:** are (are) (1), hectare, (2), square kilometer (km²) (3)
```

XML comparison:
- ID: 0; Name: square meter; Symbol: m²; Description: Square meter; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: are; Symbol: a; Description: 1 are = 100 m2;; Conversion to unit 0: `{{{val}}}*100`; Conversion from unit 0: `{{{val}}}/100`; Availability: **Level I and Level II**
- ID: 2; Name: hectare; Symbol: ha; Description: 1 hectare = 100 ares = 10000 m2 = 0.01 km2; Conversion to unit 0: `{{{val}}}*10000`; Conversion from unit 0: `{{{val}}}/10000`; Availability: **Level I and Level II**
- ID: 3; Name: square kilometer; Symbol: km²; Description: Square kilometer; Conversion to unit 0: `{{{val}}}*1000000`; Conversion from unit 0: `{{{val}}}/1000000`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 53: Radiant intensity

Removed from `10.53.md`:

```text
**Default unit:** watt per steradian ( W / sr )
```

XML comparison:
- ID: 0; Name: watt per steradian; Symbol: W/sr; Description: Watt per steradian; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 54: Radiance

Removed from `10.54.md`:

```text
**Default unit:** watt per steradian per square metre ( W / (sr * m²) )
```

XML comparison:
- ID: 0; Name: watt per steradian per square metre; Symbol: W⋅sr^−1⋅m^−2; Description: Watt per steradian per square metre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 55: Irradiance, Exitance, Radiosity

Removed from `10.55.md`:

```text
**Default unit:** watt per square metre ( W / m² )
```

XML comparison:
- ID: 0; Name: watt per square metre; Symbol: W/m²; Description: Watt per square metre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 56: Spectral radiance

Removed from `10.56.md`:

```text
**Default unit:** watt per steradian per square metre per nm (W·sr-1·m-2·nm-1)
**Opt. unit:** watt per steradian per square metre per metre (W·sr-1·m-2·m-1) (1), watt per steradian per square metre per hertz (W·sr-1·m-2·Hz-1) (2)
```

XML comparison:
- ID: 0; Name: watt per steradian per square metre per nanometre; Symbol: W·sr⁻¹·m⁻²·nm⁻¹; Description: Watt per steradian per square metre per nanometre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: watt per steradian per square metre per metre; Symbol: W·sr⁻¹·m⁻²·m⁻¹; Description: Watt per steradian per square metre per metre; Conversion to unit 0: `{{{val}}}/1e9`; Conversion from unit 0: `{{{val}}}*1e9`; Availability: **Level I and Level II**
- ID: 2; Name: watt per steradian per square metre per hertz; Symbol: W·sr⁻¹·m⁻²·Hz⁻¹; Description: Watt per steradian per square metre per hertz; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`

## CLASS1.MEASUREMENT, type 57: Spectral irradiance

Removed from `10.57.md`:

```text
**Default unit:** watt per square metre per nm (W·m-2·nm-1)
**Opt. unit:** watt per square metre per metre (W·m-2·m-1) (1), watt per square metre per hertz (W·m-2·Hz-1) (2)
```

XML comparison:
- ID: 0; Name: watt per square metre per nanometre; Symbol: W·m⁻²·nm⁻¹; Description: Watt per square metre per nanometre; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: watt per square metre per metre; Symbol: W·m⁻²·m⁻¹; Description: Watt per square metre per metre; Conversion to unit 0: `{{{val}}}/1e9`; Conversion from unit 0: `{{{val}}}*1e9`; Availability: **Level I and Level II**
- ID: 2; Name: watt per square metre per hertz; Symbol: W·m⁻²·Hz⁻¹; Description: Watt per square metre per hertz; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`

## CLASS1.MEASUREMENT, type 58: Sound pressure (acoustic pressure)

Removed from `10.58.md`:

```text
**Default unit:** pascal (Pa)
```

XML comparison:
- ID: 0; Name: pascal; Symbol: Pa; Description: Pascal; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 59: Sound energy density

Removed from `10.59.md`:

```text
**Default unit:** pascal (Pa)
```

XML comparison:
- ID: 0; Name: pascal; Symbol: Pa; Description: Pascal; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 60: Sound level

Removed from `10.60.md`:

```text
**Default unit:** decibel (dB)
```

XML comparison:
- ID: 0; Name: decibel; Symbol: dB; Description: Decibel; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 61: Radiation dose (equivalent)

Removed from `10.61.md`:

```text
**Default unit:** sievert (Sv).
**Optional unit** rem (1)
```

XML comparison:
- ID: 0; Name: sievert; Symbol: Sv; Description: Sievert; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; XML comment: Equivalent dose, J⋅kg−1
- ID: 1; Name: rem; Symbol: rem; Description: Rem; Conversion to unit 0: `{{{val}}}/100`; Conversion from unit 0: `{{{val}}}*100`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 62: Radiation dose (exposure)

Removed from `10.62.md`:

```text
**Default unit:** coulomb per kilogram (C/kg).
**Optional unit:** Röntgen/R (1)
```

XML comparison:
- ID: 0; Name: coulomb per kilogram; Symbol: C/kg; Description: Coulomb per kilogram; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: röntgen; Symbol: R; Description: Röntgen; Conversion to unit 0: `{{{val}}}*2.58e-4`; Conversion from unit 0: `{{{val}}}/2.58e-4`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 63: Power factor

Removed from `10.63.md`:

```text
**Default unit:** cos of phase angle.
```

XML comparison:
- ID: 0; Name: cos(a); Symbol: PF; Description: Ratio between power in kW and apparent power in kVA; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 64: Reactive Power

Removed from `10.64.md`:

```text
**Default unit:** VAr
**Opt. unit:** kVAr (1), MVAr (2)
```

XML comparison:
- ID: 0; Name: VAr; Symbol: VAr; Description: Reactive effect in V*A; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: kVAr; Symbol: kVAr; Description: Reactive effect in kilo V*A; Conversion to unit 0: `{{{val}}}*1000`; Conversion from unit 0: `{{{val}}}/1000`; Availability: **Level I and Level II**
- ID: 2; Name: MVAr; Symbol: MVAr; Description: Reactive effect in mega V*A; Conversion to unit 0: `{{{val}}}*1000000`; Conversion from unit 0: `{{{val}}}/1000000`; Availability: **Level I and Level II**

## CLASS1.MEASUREMENT, type 65: Reactive Energy

Removed from `10.65.md`:

```text
**Default unit:** kVArh
**Opt. unit:** MVArh (1), VArh (2)
The default unit is kVArh rather than the base unit VArh for historical reasons; VArh is available as unit 2.
```

XML comparison:
- ID: 0; Name: kVArh; Symbol: kVArh; Description: Reactive energy in kilo V*A*h; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: MVArh; Symbol: MVArh; Description: Reactive energy in mega V*A*h; Conversion to unit 0: `{{{val}}}*1000`; Conversion from unit 0: `{{{val}}}/1000`; Availability: **Level I and Level II**
- ID: 2; Name: VArh; Symbol: VArh; Description: Reactive energy in V*A*h; Conversion to unit 0: `{{{val}}}/1000`; Conversion from unit 0: `{{{val}}}*1000`; Availability: **Level I and Level II**

## CLASS1.DATA, type 4: Relative strength

Removed from `15.4.md`:

```text
### Coding of units (Level I)

 | Code | Description  |
 | :----: | ----------- |
 | 0    | **Byte count = 2**: Min = 0, Max = 255 <br> **Byte count = 3**: Min = 0, Max = 65535 <br> and so on... |
 | 1    | dB (decibel, relative level) |
 | 2    | dBV (decibel relative to 1 V) |
 | 3    | dBm (decibel relative to 1 mW) |

### Coding of units (Level II)

Units 0-3 are the same as for Level I. Level II adds

 | Code | Description  |
 | :----: | ----------- |
 | 4    | dBu (decibel relative to 0.775 V), Level II only |

dBu and dBV differ by a fixed offset: dBu = dBV + 2.2185 (20·log10(1/0.775)). A Level I node can send dBV (2) and the receiver can show the value as dBu.
```

XML comparison:
- ID: 0; Name: Integer; Symbol: (none); Description: Integer value from 0 to a maximum set by the byte count (byte count 2: 0-255, byte count 3: 0-65535, ...).; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`
- ID: 1; Name: dB; Symbol: dB; Description: Relative level in decibel.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`
- ID: 2; Name: dBV; Symbol: dBV; Description: Voltage level in decibel relative to 1 V.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`
- ID: 3; Name: dBm; Symbol: dBm; Description: Power level in decibel relative to 1 mW.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**; Convertible: `false`
- ID: 4; Name: dBu; Symbol: dBu; Description: Voltage level in decibel relative to 0.775 V (Level II only).; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Only available in Level II**; Convertible: `false`; XML comment: dBu = dBV + 2.2185 (20*log10(1/0.775))

## CLASS1.DATA, type 5: Signal Level

Removed from `15.5.md`:

```text
### Coding of units (Level I)
 | Code | Description                                                                                        |
 | :----: | -----------                                                                                        |
 | 0    | (0-100) percentage.                                                                               |
 | 1    | **Byte count = 2**: Min = 0, Max = 255<br>**Byte count = 3**: Min = 0, Max = 65535<br>  and so on... |


Units for Level II are the same as for Level I for the first four units.
```

XML comparison:
- ID: 0; Name: Percent; Symbol: (none); Description: Level 0-100 percent.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: Integer; Symbol: (none); Description: Integer value.; Conversion to unit 0: `({{{val}}}*100)/{{{max}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

## CLASS1.DATA, type 6: Signal Quality

Removed from `15.6.md`:

```text
### Coding of units (Level I)

 | Code | Description                                                                                        |
 | :----: | -----------                                                                                        |
 | 0    | 0-100, Percent                                                                                     |
 | 1    | **Byte count = 2**: Min = 0, Max = 255  **Byte count = 3**: Min = 0, Max = 65535  and so on... |
 | 2    | dBm  |
 | 3    | To be defined |

Units for Level II are the same as for Level I for the first four units.
```

XML comparison:
- ID: 0; Name: Percent; Symbol: (none); Description: Level 0-100 percent.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 1; Name: Integer; Symbol: (none); Description: Integer value.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**
- ID: 2; Name: RSSI; Symbol: (none); Description: Receive Signal Strength in dBm.; Conversion to unit 0: `{{{val}}}`; Conversion from unit 0: `{{{val}}}`; Availability: **Level I and Level II**

Comparison note: the removed markdown listed unit 2 as dBm and unit 3 as “To be defined”. The XML instead defines unit 2 as RSSI (Receive Signal Strength in dBm) and defines no unit 3.

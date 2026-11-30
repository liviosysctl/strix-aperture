//! A colour with opacity, and the contrast of WCAG 2.x.

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Colour {
    r: f64,
    g: f64,
    b: f64,
    a: f64,
}

impl Colour {
    /// `#rrggbb` or `#rrggbbaa`. Short forms are not accepted, so every value is exact.
    pub fn parse(text: &str) -> Option<Self> {
        let hex = text.strip_prefix('#')?;
        if !(hex.len() == 6 || hex.len() == 8) || !hex.bytes().all(|b| b.is_ascii_hexdigit()) {
            return None;
        }
        let byte = |i: usize| u8::from_str_radix(&hex[i..i + 2], 16).ok().map(|v| f64::from(v) / 255.0);
        Some(Self { r: byte(0)?, g: byte(2)?, b: byte(4)?, a: if hex.len() == 8 { byte(6)? } else { 1.0 } })
    }

    pub fn with_alpha(self, a: f64) -> Self {
        Self { a, ..self }
    }

    /// This colour laid over an opaque ground.
    pub fn over(self, ground: Self) -> Self {
        let mix = |top: f64, under: f64| top * self.a + under * (1.0 - self.a);
        Self { r: mix(self.r, ground.r), g: mix(self.g, ground.g), b: mix(self.b, ground.b), a: 1.0 }
    }

    pub fn luminance(self) -> f64 {
        let linear = |c: f64| if c <= 0.03928 { c / 12.92 } else { ((c + 0.055) / 1.055).powf(2.4) };
        0.2126 * linear(self.r) + 0.7152 * linear(self.g) + 0.0722 * linear(self.b)
    }

    /// The contrast ratio between two opaque colours, 1 to 21.
    pub fn contrast(self, other: Self) -> f64 {
        let (a, b) = (self.luminance(), other.luminance());
        (a.max(b) + 0.05) / (a.min(b) + 0.05)
    }
}

#[cfg(test)]
mod tests {
    use super::Colour;

    #[test]
    fn black_on_white_is_twenty_one() {
        let (black, white) = (Colour::parse("#000000").unwrap(), Colour::parse("#ffffff").unwrap());
        assert!((black.contrast(white) - 21.0).abs() < 1e-9);
    }

    #[test]
    fn glass_takes_the_colour_behind_it() {
        let glass = Colour::parse("#00000080").unwrap().over(Colour::parse("#ffffff").unwrap());
        assert!((glass.luminance() - Colour::parse("#7f7f7f").unwrap().luminance()).abs() < 0.01);
    }

    #[test]
    fn short_forms_are_refused() {
        assert!(Colour::parse("#fff").is_none());
        assert!(Colour::parse("ffffff").is_none());
    }
}

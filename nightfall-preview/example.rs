use std::collections::HashMap;
use std::fmt::{self, Display};
use std::marker::PhantomData;

const DEFAULT_ACCENT: &str = "#7DD3FC";

type TokenMap<'a> = HashMap<&'a str, Color<'a>>;

#[derive(Debug, Clone, PartialEq, Eq)]

struct Color<'a> {
    name: &'a str,
    value: &'a str,
}

trait Render {
    fn render(&self) -> String;
}

impl Render for Color<'_> {
    fn render(&self) -> String {
        format!("{}: {}", self.name, self.value)
    }
}

impl Display for Color<'_> {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(formatter, "{} ({})", self.name, self.value)
    }
}

struct Repository<'repo, T> {
    name: &'repo str,
    _kind: PhantomData<T>,
}

impl<'repo, T> Repository<'repo, T> {
    fn new(name: &'repo str) -> Self {
        Self { name, _kind: PhantomData }
    }
}

fn select<'a, T: AsRef<str> + ?Sized>(key: &'a str, fallback: &'a T) -> &'a str {
    if key.is_empty() {
        fallback.as_ref()
    } else {
        key
    }
}

macro_rules! token {
    ($name:expr, $value:expr) => {
        Color { name: $name, value: $value }
    };
}

fn main() {
    let mut palette: TokenMap<'_> = HashMap::new();

    palette.insert("accent", token!("accent", DEFAULT_ACCENT));
    palette.insert("background", token!("background", "#11131B"));

    let selected = palette.get("accent").cloned().unwrap_or(Color {
        name: "fallback",
        value: DEFAULT_ACCENT,
    });

    let description = match selected {
        Color { name: "accent", value } if value.starts_with('#') => value,
        Color { value, .. } => value,
    };

    let values: Vec<_> = palette.values()
        .filter(|color| color.value.len() == 7)
        .map(Render::render)
        .collect();

    let repository = Repository::<Color<'_>>::new("nightfall-preview");

    for (index, value) in values.iter().enumerate() {
        println!("{index}: {value}");
    }

    println!("{}: {}", repository.name, select(description, &"unset"));
}

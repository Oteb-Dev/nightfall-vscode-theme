"""Examples of Python syntax beyond ordinary names, strings and functions."""

from collections.abc import AsyncIterator, Callable, Iterator
from contextlib import contextmanager
from dataclasses import dataclass, field
from enum import StrEnum, auto
from typing import ClassVar, Generic, Protocol, TypeVar, TypedDict

T = TypeVar("T")


class SupportsRender(Protocol):
    """Structural typing and protocol members."""

    def render(self, *, compact: bool = False) -> str: ...


class State(StrEnum):
    READY = auto()
    LOADING = auto()
    FAILED = auto()


class TokenData(TypedDict, total=False):
    name: str
    value: str
    tags: list[str]


@dataclass(slots=True, frozen=True)

class ColorToken(Generic[T]):
    name: str
    value: T
    aliases: tuple[str, ...] = ()
    metadata: dict[str, object] = field(default_factory=dict, compare=False)
    count: ClassVar[int] = 0

    @property
    def css_value(self) -> str:
        return f"var(--{self.name}, {self.value})"


def transform(
    value: T,
    operation: Callable[[T], str],
    /,
    *,
    fallback: str | None = None,
) -> str:
    """Show positional-only args, keyword-only args and union types."""
    try:
        return operation(value)
    except (TypeError, ValueError) as error:
        return fallback or f"{type(error).__name__}: {error}"


@contextmanager
def temporary_state(state: State) -> Iterator[State]:
    print(f"enter: {state.name}")

    try:
        yield state
    finally:
        print("exit")


def parse_items(source: str) -> Iterator[tuple[int, str]]:
    return ((index, line.strip()) for index, line in enumerate(source.splitlines(), 1))


async def load_tokens() -> AsyncIterator[TokenData]:
    for token in ({"name": "accent", "value": "#7DD3FC"}, {"tags": ["async"]}):
        yield token


def inspect_status(status: int | str) -> str:
    match status:
        case 200 | 201:
            return "success"
        case code if isinstance(code, int) and code >= 500:
            return f"server error: {code}"
        case {"state": "ready", "count": count}:
            return f"ready: {count}"
        case _:
            return "unknown"


def build_palette(*names: str) -> dict[str, ColorToken[str]]:
    return {
        name: ColorToken(name=name, value=f"#{index:06X}", aliases=(name.upper(),))
        for index, name in enumerate(names, start=1)
        if name.isidentifier()
    }


PALETTE = build_palette("background", "foreground", "accent")
SELECTED = [token.css_value for token in PALETTE.values() if token.metadata is not None]

with temporary_state(State.READY) as current:
    print(current, transform(PALETTE["accent"], lambda token: token.css_value))

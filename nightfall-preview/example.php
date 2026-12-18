<?php
declare(strict_types=1);

namespace Nightfall\Preview;

use Attribute;
use Stringable;

#[Attribute(Attribute::TARGET_CLASS | Attribute::TARGET_METHOD)]
final readonly class PreviewTag
{
    public function __construct(public string $label, public int $priority = 1) {}
}

enum ColorMode: string
{
    case Dark = 'dark';
    case HighContrast = 'high-contrast';
}

interface Describable
{
    public function describe(): string;
}

#[PreviewTag('color-token')]
final class ThemeColor implements Describable
{
    public function __construct(
        public string $name,
        public string|Stringable $value,
        private ?ColorMode $mode = null,
    ) {}

    public function describe(): string
    {
        return "{$this->name}: {$this->value}";
    }

    public function modeLabel(): string
    {
        return $this->mode?->value ?? 'unspecified';
    }
}

function formatColor(ThemeColor $color, string $prefix = 'token'): string
{
    return match ($color->name) {
        'accent' => "$prefix: {$color->describe()}",
        'background' => "{$color->describe()} (surface)",
        default => "{$color->describe()} (custom)",
    };
}

$colors = [
    new ThemeColor(name: 'accent', value: '#7DD3FC', mode: ColorMode::Dark),
    new ThemeColor(name: 'background', value: '#11131B'),
];

$formatter = static fn (ThemeColor $color): string => $color->describe();
$descriptions = array_map($formatter, $colors);

$tokens = array_map(
    static fn (ThemeColor $color): string => formatColor($color),
    $colors,
);

$message = sprintf(
    "Nightfall token count: %d\nFirst token: %s",
    count($tokens),
    $descriptions[0],
);

echo $message . PHP_EOL;

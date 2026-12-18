using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;

namespace NightfallPreview;

public enum Severity { Trace, Information, Warning, Error }

[AttributeUsage(AttributeTargets.Class | AttributeTargets.Property)]
public sealed class PreviewAttribute(string label) : Attribute
{
    public string Label { get; } = label;
}

public interface IRenderable<in T>
{
    string Render(T value);
}

public abstract record ThemeNode(string Name);
public sealed record TokenNode(string Name, string Value) : ThemeNode(Name);
public sealed record GroupNode(string Name, IReadOnlyList<ThemeNode> Children) : ThemeNode(Name);

/// <summary>Records, required members, patterns, events, and modern expressions.</summary>
public sealed class ThemePalette<T> : IRenderable<T> where T : notnull
{
    public const string ThemeName = "Nightfall";
    public required Dictionary<string, T> Colors { get; init; }
    public event EventHandler? TokenAdded;

    [Preview("primary")]
    public required T Accent { get; init; }

    public string Render(T value) => $"""Token value: "{value}" """;

    public string Describe(ThemeNode node) => node switch
    {
        TokenNode { Name.Length: > 0, Value: var value } => $"{node.Name}: {value}",
        GroupNode(var name, var children) => $"{name} ({children.Count} itens)",
        _ => "nó desconhecido",
    };

    public void Add(string name, T value)
    {
        Colors[name] = value;
        TokenAdded?.Invoke(this, EventArgs.Empty);
    }

    public static bool IsHexColor(string value) =>
        Regex.IsMatch(value, @"^#[0-9a-fA-F]{6}$");

    public IEnumerable<string> Names() =>
        from entry in Colors
        where entry.Key.Length > 2
        orderby entry.Key
        select entry.Key;
}

public static class Program
{
    public static void Main()
    {
        var palette = new ThemePalette<string>
        {
            Colors = new() { ["background"] = "#11131B" },
            Accent = "#7DD3FC",
        };
        palette.TokenAdded += (_, _) => Console.WriteLine("A token was added");
        palette.Add("accent", palette.Accent);
        Console.WriteLine(palette.Describe(new TokenNode("accent", palette.Accent)));
    }
}

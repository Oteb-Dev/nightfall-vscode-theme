package main

import (
	"context"
	"errors"
	"fmt"
	"iter"
	"log/slog"
	"maps"
	"slices"
	"sync"
)

type Identifier interface {
	~string | ~int
}

type Token[T Identifier] struct {
	Name     T              `json:"name" yaml:"name"`
	Value    string         `json:"value,omitempty"`
	Metadata map[string]any `json:"metadata,omitempty"`
}

type Renderer interface {
	Render(context.Context) (string, error)
}

type Palette map[string]Token[string]

const (
	StateUnknown = iota
	StateReady
	StateFailed
)

var ErrMissingToken = errors.New("token not found")

func Lookup[K comparable, V any](items map[K]V, key K) (V, bool) {
	value, ok := items[key]

	return value, ok
}

func (token Token[T]) Render(ctx context.Context) (string, error) {
	select {
		case <-ctx.Done():
			return "", ctx.Err()
		default:
			if token.Value == "" {
				return "", fmt.Errorf("%w: %v", ErrMissingToken, token.Name)
			}

			return fmt.Sprintf("%v = %s", token.Name, token.Value), nil
	}
}

func Values[K comparable, V any](items map[K]V) iter.Seq[V] {
	return func(yield func(V) bool) {
		for value := range maps.Values(items) {
			if !yield(value) {
				return
			}
		}
	}
}

func main() {
	palette := Palette{
		"background": {Name: "background", Value: "#11131B"},
		"accent":     {Name: "accent", Value: "#7DD3FC"},
	}

	ctx, cancel := context.WithCancel(context.Background())

	defer cancel()

	var group sync.WaitGroup
	for token := range Values(palette) {
		group.Add(1)

		go func() {
			defer group.Done()

			if value, err := token.Render(ctx); err == nil {
				slog.Info(value, "state", StateReady)
			} else if errors.Is(err, ErrMissingToken) {
				slog.Warn("empty token", "error", err)
			}
		}()
	}

	group.Wait()

	names := slices.Collect(maps.Keys(palette))
	slices.SortFunc(names, func(a, b string) int { return len(a) - len(b) })

	for _, name := range names {
		switch value := any(palette[name]).(type) {
			case Token[string]:
				fmt.Printf("%s: %s\n", name, value.Value)
			case fmt.Stringer:
				fmt.Println(value.String())
			default:
				fmt.Printf("unknown token type: %T\n", value)
		}
	}
}

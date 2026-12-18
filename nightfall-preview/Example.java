package preview;

import java.io.IOException;
import java.lang.annotation.*;
import java.nio.file.Path;
import java.util.*;
import java.util.concurrent.*;
import java.util.function.Function;
import java.util.stream.Collectors;

/** Records, sealed types, annotations, lambdas, method references and patterns. */
@PreviewTag(value = "java", priority = 2)
public final class Example<T extends CharSequence> implements AutoCloseable {
    private static final String MULTILINE = """
            A Java text block preserves line breaks.
            It also includes escapes, interpolation-like text: %s.
            """.formatted("${not-interpolated}");

    private final List<T> values;
    private boolean closed;

    public Example(List<T> values) {
        this.values = List.copyOf(values);
    }

    public <R> Map<String, R> transform(Function<? super T, ? extends R> mapper) {
        return values.stream()
                .collect(Collectors.toMap(Object::toString, mapper));
    }

    public Optional<T> first() {
        return values.stream().findFirst();
    }

    public CompletableFuture<String> renderAsync(Executor executor) {
        return CompletableFuture.supplyAsync(this::describeUnchecked, executor)
                .exceptionally(error -> "failed: " + error.getMessage());
    }

    public String describe() throws IOException {
        var path = Path.of("nightfall-preview", "Example.java");

        try {
            return "%s (%d values) at %s".formatted(MULTILINE.strip(), values.size(), path);
        } catch (IllegalArgumentException | SecurityException exception) {
            throw new IOException("Unable to describe preview", exception);
        }
    }

    private String describeUnchecked() {
        try {
            return describe();
        } catch (IOException exception) {
            return exception.getLocalizedMessage();
        }
    }

    @Override
    public void close() {
        closed = true;
    }

    public boolean isClosed() {
        return closed;
    }
}

@Retention(RetentionPolicy.RUNTIME)
@Target({ElementType.TYPE, ElementType.METHOD, ElementType.TYPE_USE})

@interface PreviewTag {
    String value();
    int priority() default 1;
}

sealed interface Entry permits ColorEntry, GroupEntry {}

record ColorEntry(String name, String value) implements Entry {}

record GroupEntry(String name, List<Entry> children) implements Entry {}

final class PatternExamples {
    static String label(Object value) {
        return switch (value) {
            case null -> "missing";
            case String text when !text.isBlank() -> text.strip();
            case Integer number -> "number=%d".formatted(number);
            case ColorEntry(var name, var color) -> name + "=" + color;
            case GroupEntry(var name, var entries) when !entries.isEmpty() ->
                    name + " (" + entries.size() + ")";
            default -> value.toString();
        };
    }

    static <T> List<T> nonNull(List<T> values) {
        return values.stream().filter(Objects::nonNull).toList();
    }
}

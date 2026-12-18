#include <stdbool.h>
#include <stddef.h>
#include <stdio.h>
#include <string.h>

#define THEME_NAME "Nightfall"

#define TOKEN_COUNT(items) (sizeof(items) / sizeof((items)[0]))
#define STRINGIFY(value) #value

typedef enum {
    TOKEN_SURFACE = 1u << 0,
    TOKEN_TEXT = 1u << 1,
    TOKEN_ACCENT = 1u << 2
} TokenKind;

typedef struct {
    const char *name;
    const char *value;

    TokenKind kind;
} ThemeToken;

typedef const char *(*Formatter)(const ThemeToken *token);

static const char *format_name(const ThemeToken *token) {
    return token->name;
}

static bool has_prefix(const char *text, const char *prefix) {
    return strncmp(text, prefix, strlen(prefix)) == 0;
}

int main(void) {
    const ThemeToken tokens[] = {
        {.name = "background", .value = "#11131B", .kind = TOKEN_SURFACE},
        {.name = "foreground", .value = "#F8F8F2", .kind = TOKEN_TEXT},
        {.name = "accent", .value = "#7DD3FC", .kind = TOKEN_ACCENT},
    };
    Formatter formatter = format_name;

    for (size_t index = 0; index < TOKEN_COUNT(tokens); ++index) {
        const ThemeToken *token = &tokens[index];

        switch (token->kind) {
            case TOKEN_SURFACE:
            case TOKEN_TEXT:
            case TOKEN_ACCENT:
                printf("%s: %s (%s)\n", formatter(token), token->value, THEME_NAME);
                break;
            default:
                fprintf(stderr, "Unknown kind: %d\n", (int)token->kind);
        }
    }

    const char *section = "editor.background";

    printf("%s starts with editor: %s\n", section, has_prefix(section, "editor") ? "yes" : "no");
    puts("Preprocessor token: " STRINGIFY(TOKEN_COUNT));
    return 0;
}

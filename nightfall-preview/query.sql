-- CTEs, window functions, casts, JSON operators, constraints and transactions.
CREATE TABLE theme_tokens (
    token_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    theme_name TEXT NOT NULL CHECK (length(theme_name) > 0),
    token_name TEXT NOT NULL,
    token_value JSONB NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

    UNIQUE (theme_name, token_name)
);

WITH changed AS (
    INSERT INTO theme_tokens (theme_name, token_name, token_value)

    VALUES
        ('Nightfall', 'editor.background', '{"color":"#11131B","alpha":1}'),
        ('Nightfall', 'editor.selectionBackground', '{"color":"#334155","alpha":0.6}')
    ON CONFLICT (theme_name, token_name)

    DO UPDATE SET token_value = EXCLUDED.token_value, updated_at = now()

    RETURNING token_id, theme_name, token_name, token_value, updated_at
),
ranked AS (
    SELECT
        token_name,
        token_value ->> 'color' AS color,
        (token_value ->> 'alpha')::numeric AS alpha,

        row_number() OVER (PARTITION BY theme_name ORDER BY token_name) AS position,
        lag(updated_at) OVER (ORDER BY updated_at) AS previous_update
    FROM changed
)
SELECT
    token_name,
    color,

    CASE
        WHEN alpha < 1 THEN 'translucent'
        WHEN color ~ '^#[[:xdigit:]]{6}$' THEN 'opaque hex'
        ELSE 'other format'
    END AS color_kind,

    position,
    previous_update

FROM ranked
WHERE color IS NOT NULL
ORDER BY position DESC
LIMIT 50 OFFSET 0;

BEGIN;
UPDATE theme_tokens

SET token_value = jsonb_set(token_value, '{alpha}', '0.25'::jsonb)

WHERE theme_name = 'Nightfall' AND token_name LIKE 'editor.%'
    RETURNING token_name, token_value;
ROLLBACK;

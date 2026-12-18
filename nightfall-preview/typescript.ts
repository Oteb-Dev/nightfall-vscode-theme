/** Demonstrates syntax constructs that themes often leave to editor defaults. */
type ThemeName = "Nightfall" | "Custom";
type DeepReadonly<T> = {
    readonly [K in keyof T]: T[K] extends object ? DeepReadonly<T[K]> : T[K];
};
type Result<T> = { ok: true; value: T } | { ok: false; reason: string };

enum Severity {
    Trace = 10,
    Notice = 20,
    Failure = 30,
}

namespace PreviewUtilities {
    export const buildId = Symbol("preview-build");

    export function assertNever(value: never): never {
        throw new Error(`Unexpected value: ${String(value)}`);
    }
}

interface Token<TValue = string> {
    readonly key: string;

    value: TValue;
    metadata?: Record<string, unknown>;
}

abstract class TokenStore<T extends Token> {
    protected readonly listeners: Array<(key: string) => void> = [];

    abstract get(key: string): T | undefined;

    protected notify(key: string): void {
        this.listeners.forEach((listener) => listener(key));
    }

    *keys(): Generator<string, void, undefined> {
        yield "editor.background";
        yield "editor.foreground";
    }
}

class PreviewStore extends TokenStore<Token> {
    #tokens = new Map<string, Token>();

    constructor(initial: readonly Token[]) {
        super();
    
        for (const token of initial) this.#tokens.set(token.key, token);
    }

    override get(key: string): Token | undefined {
        return this.#tokens.get(key);
    }

    get size(): number {
        return this.#tokens.size;
    }
}

function log<This, Args extends unknown[], Return>(
    target: (this: This, ...args: Args) => Return,

    context: ClassMethodDecoratorContext<This, (this: This, ...args: Args) => Return>,
) {
    return function (this: This, ...args: Args): Return {
        console.debug(context.kind, context.name);
        return target.call(this, ...args);
    };
}

class PreviewMessage {
    @log
    static create(message: string): PreviewMessage {
        return new PreviewMessage(message);
    }

    private constructor(readonly message: string) {}
}

const initialTokens = [
    { key: "editor.background", value: "#11131B" },
    { key: "editor.foreground", value: "#F8F8F2" },
] as const satisfies readonly Token[];

const store = new PreviewStore(initialTokens);
const immutableStore: DeepReadonly<Token> | undefined = store.get("editor.background");

function parseToken<T extends Token>(token: T): Result<T> {
    if (!token.key.includes(".")) {
        return { ok: false, reason: "A chave não contém uma seção." };
    }

    return { ok: true, value: token };
}

const describe = (level: Severity, result: Result<Token>): string => {
    switch (level) {
        case Severity.Notice:
            return result.ok ? `Token: ${result.value.key}` : result.reason;
        case Severity.Failure:
            return "Falha ao carregar o token";
        case Severity.Trace:
            return "Rastreamento";
        default:
            return PreviewUtilities.assertNever(level);
    }
};

const matcher = String.raw`(?<section>[a-zA-Z]+)\.(?<name>[\w.]+)`;
const sections = [...store.keys()].map((key) => key.match(matcher)?.groups);

void immutableStore;
void sections;

console.info(describe(Severity.Notice, parseToken(initialTokens[0])));

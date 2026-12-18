import { useId, useMemo, useState, type ReactNode } from "react";

interface PreviewCardProps {
    title: string;
    children: ReactNode;
    selected?: boolean;
}

export function PreviewCard({
    title,
    children,
    selected = false,
}: PreviewCardProps) {
    const descriptionId = useId();
    const [expanded, setExpanded] = useState(false);

    const labels = useMemo(() => [title, selected ? "selecionado" : "normal"], [title, selected]);
    const className = selected ? "preview-card is-selected" : "preview-card";

    return (
        <section
            className={className}
            aria-label={title}
            aria-describedby={descriptionId}
            data-state={expanded ? "expanded" : "collapsed"}
        >
            <h2>{title}</h2>
            <p id={descriptionId}>{labels.join(" · ")}</p>
            <div className="preview-card__content">{children}</div>
            {expanded && <aside role="status">A pré-visualização está aberta.</aside>}
            <button
                type="button"
                aria-pressed={expanded}
                onClick={(event) => {
                    event.preventDefault();
                    setExpanded((current) => !current);
                }}
            >
                {expanded ? "Fechar amostra" : "Abrir amostra"}
            </button>
        </section>
    );
}

export function CardGrid({ children }: { children: ReactNode }) {
    return <main className="card-grid">{children}</main>;
}

# Jupiter Admin Kit — Tailwind CSS v4

Part of the Jupiter Admin Kit design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for working in Tailwind: the theme, how the roles map to utilities, and dark mode. Every value here comes from the same tokens as `tokens.json`.

## Tailwind CSS v4
The same tokens as a Tailwind v4 theme (also in `assets/tailwind.css`): classes such as `bg-primary text-on-primary rounded-control`, `bg-page text-ink` and `border-line` then follow Jupiter Admin Kit.

The theme itself is [`assets/tailwind.css`](../assets/tailwind.css) beside this skill: import it after `@import "tailwindcss";`. It declares every token as a variable — the three colour layers (`--color-brand-600` → `--color-action-primary-background` → `--color-button-primary-background`), text, spacing, radius, shadow and motion roles — and declares the colour layers again for dark mode (`.dark`, `[data-theme="dark"]`, the system setting) and each sub-brand (`[data-brand]`).

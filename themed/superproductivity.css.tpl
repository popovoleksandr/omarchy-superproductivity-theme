/* Super Productivity: the Omarchy palette
 * (omarchy-superproductivity-theme template)
 *
 * Omarchy renders this template from the current theme's colors.toml on every
 * theme switch, and a theme-set hook copies the result to Super Productivity's
 * styles.css, which the desktop app reloads live.
 *
 * These variables colour nothing by themselves. The "Omarchy" and "Omarchy
 * Minimal" themes, chosen in Super Productivity's own Theme list, read them.
 */

:root {
  /* The theme's colours, and each as "r,g,b" where an alpha is needed. */
  --omarchy-foreground: {{ foreground }};
  --omarchy-foreground-rgb: {{ foreground_rgb }};
  --omarchy-accent: {{ accent }};
  --omarchy-accent-rgb: {{ accent_rgb }};
  --omarchy-background: {{ background }};
  --omarchy-background-rgb: {{ background_rgb }};
  --omarchy-red: {{ red }};
  --omarchy-red-rgb: {{ red_rgb }};
  --omarchy-dark-background: {{ dark_background }};
  --omarchy-bright-foreground: {{ bright_foreground }};
  --omarchy-green: {{ green }};
  --omarchy-yellow: {{ yellow }};
  --omarchy-selection-background: {{ selection_background }};
  --omarchy-selection-foreground: {{ selection_foreground }};

  /* Blends: the first colour moved the given share of the way to the second. */
  --omarchy-mix-accent-background-90: {{ mix accent background 90% }};
  --omarchy-mix-accent-background-90-rgb: {{ mix_rgb accent background 90% }};
  --omarchy-mix-accent-background-82: {{ mix accent background 82% }};
  --omarchy-mix-accent-background-82-rgb: {{ mix_rgb accent background 82% }};
  --omarchy-mix-accent-background-68: {{ mix accent background 68% }};
  --omarchy-mix-accent-background-68-rgb: {{ mix_rgb accent background 68% }};
  --omarchy-mix-accent-background-45: {{ mix accent background 45% }};
  --omarchy-mix-accent-background-45-rgb: {{ mix_rgb accent background 45% }};
  --omarchy-mix-accent-foreground-15: {{ mix accent foreground 15% }};
  --omarchy-mix-accent-foreground-15-rgb: {{ mix_rgb accent foreground 15% }};
  --omarchy-mix-accent-foreground-25: {{ mix accent foreground 25% }};
  --omarchy-mix-accent-foreground-25-rgb: {{ mix_rgb accent foreground 25% }};
  --omarchy-mix-accent-foreground-35: {{ mix accent foreground 35% }};
  --omarchy-mix-accent-foreground-35-rgb: {{ mix_rgb accent foreground 35% }};
  --omarchy-mix-red-background-90: {{ mix red background 90% }};
  --omarchy-mix-red-background-90-rgb: {{ mix_rgb red background 90% }};
  --omarchy-mix-red-background-82: {{ mix red background 82% }};
  --omarchy-mix-red-background-82-rgb: {{ mix_rgb red background 82% }};
  --omarchy-mix-red-background-68: {{ mix red background 68% }};
  --omarchy-mix-red-background-68-rgb: {{ mix_rgb red background 68% }};
  --omarchy-mix-red-background-45: {{ mix red background 45% }};
  --omarchy-mix-red-background-45-rgb: {{ mix_rgb red background 45% }};
  --omarchy-mix-red-foreground-15: {{ mix red foreground 15% }};
  --omarchy-mix-red-foreground-15-rgb: {{ mix_rgb red foreground 15% }};
  --omarchy-mix-red-foreground-25: {{ mix red foreground 25% }};
  --omarchy-mix-red-foreground-25-rgb: {{ mix_rgb red foreground 25% }};
  --omarchy-mix-red-foreground-35: {{ mix red foreground 35% }};
  --omarchy-mix-red-foreground-35-rgb: {{ mix_rgb red foreground 35% }};
  --omarchy-mix-background-foreground-6: {{ mix background foreground 6% }};
  --omarchy-mix-background-foreground-10: {{ mix background foreground 10% }};
  --omarchy-mix-background-foreground-14: {{ mix background foreground 14% }};
  --omarchy-mix-background-foreground-8: {{ mix background foreground 8% }};
  --omarchy-mix-foreground-background-35: {{ mix foreground background 35% }};
  --omarchy-mix-background-foreground-18: {{ mix background foreground 18% }};
  --omarchy-mix-background-foreground-4: {{ mix background foreground 4% }};
  --omarchy-mix-background-foreground-24: {{ mix background foreground 24% }};
  --omarchy-mix-background-foreground-5: {{ mix background foreground 5% }};
  --omarchy-mix-foreground-background-14: {{ mix foreground background 14% }};
  --omarchy-mix-dark-background-background-50: {{ mix dark_background background 50% }};
  --omarchy-mix-background-foreground-2: {{ mix background foreground 2% }};
  --omarchy-mix-background-foreground-3: {{ mix background foreground 3% }};
  --omarchy-mix-background-foreground-7: {{ mix background foreground 7% }};
  --omarchy-mix-background-foreground-9: {{ mix background foreground 9% }};
  --omarchy-mix-background-foreground-12: {{ mix background foreground 12% }};
}

# Muyu

> [!WARNING]
> **Work in progress.** The project is still under active development. Public APIs, module organization, and configuration semantics may change.

Muyu is a personal [GNU Guix](https://guix.gnu.org/) channel. Its current focus is **Craft**, a small declarative configuration framework for constructing reusable Guix and Guix Home configurations.

## Craft

Craft separates configuration declaration, configuration composition, and final artifact generation. A configuration component declares its available options and defaults; settings from the component itself and from users are then collected, validated, combined, and resolved before the final Guix objects or configuration files are produced.

The current implementation supports typed options, cross-recipe option references, configurable combining and ordering rules, dependency resolution, and basic error checking. The framework is still experimental, but the core configuration model and evaluation process are already covered by tests.

### Recipe

A **recipe** describes a reusable configuration component. It declares:

* **options**: the configurable inputs, their defaults, types, and combination rules;
* **settings**: configuration contributed to the recipe itself or to other recipes;
* **products**: the final Guix services, packages, files, or other objects generated from the resolved configuration.

Recipes may refer to options from themselves or other recipes. Craft resolves these dependencies and combines settings in a deterministic order, allowing reusable defaults and user overrides to coexist without coupling every component directly to a complete system configuration.

### Matter

A **matter** is Craft's composable representation of configuration content. Instead of immediately converting values into text or files, matters keep configuration data in a form that can still be selected, merged, templated, or transformed.

Craft currently provides basic value, aspect, and fuse operations, together with experimental matter types for text, templates, TOML, JSON, YAML, and binary data. These values can later be lowered into Guix gexps and concrete configuration files during the build stage.

## Current status

The repository currently contains the initial Craft configuration system and early Guix Home recipe experiments, including recipes for Zsh, Starship, and shared theme configuration. These recipes are primarily being used to validate and refine the framework.

## Planned work

Near-term work will focus on:

* stabilizing the `recipe` and `matter` APIs;
* improving diagnostics, validation, and end-to-end tests;
* completing reusable recipes for Zsh, Starship, and theme management;
* adding more recipe instances for common shell, terminal, editor, and Guix Home components;
* extending matter lowering, serialization, and template composition;
* providing practical examples and user-facing documentation.

## License

Muyu is licensed under the GNU General Public License v3.0 or later.

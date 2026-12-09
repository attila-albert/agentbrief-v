# agentbrief (V)

A tiny, dependency-free V module for writing a **six-line project brief** before you hand a task to an AI coding agent such as Claude Code, Codex, Gemini CLI or a local model. Also available for [Rust](https://crates.io/crates/agent-brief), [Dart](https://pub.dev/packages/agent_brief), [Go](https://pkg.go.dev/github.com/attila-albert/agent-brief), [Elm](https://package.elm-lang.org/packages/attila-albert/elm-agent-brief/latest/), [Ruby](https://rubygems.org/gems/agent_brief), [D](https://code.dlang.org/packages/agent-brief) and [TypeScript on JSR](https://jsr.io/@ninjabuilder/agent-brief).

## Why

Agents do their best work when the task is small and the finish line is clear. Six lines are enough: goal, context, done when, out of scope, files, checks.

## Install

    v install attila_albert.agentbrief

## Use

```v
import attila_albert.agentbrief

b := agentbrief.Brief{ goal: "Add a dark mode switch", context: "Vweb app, theme in static/theme.css", done_when: "The switch flips the theme and survives a reload", out_of_scope: "Only the theme file changes", files: "static/theme.css", checks: "v test . and a screenshot in both themes" }
problems := agentbrief.check(b)
println(if problems.len > 0 { problems.join("\n") } else { agentbrief.build(b) })
```

`check` returns a list of problems (empty means ready). `build` returns the six lines to paste into your agent.

## Licence

MIT. Made by the team behind [Ninja Builder](https://ninjabuilder.app), a desktop app for building apps with the AI plan you already pay for (Claude, ChatGPT, Gemini or a local model), with a live preview, checkpoints and playbooks.

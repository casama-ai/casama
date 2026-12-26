# Casama Dart SDK sample

A small external app built on [`casama_sdk`](https://pub.dev/packages/casama_sdk): it signs up or
signs in, creates a workspace, adds an OpenRouter model key, creates a bot, sends one message and
streams the run live. The [Dart SDK guide](https://docs.casama.ai/develop/sdk) explains the client,
workspaces, bots, and live run events.

## Try it

From this folder:

```sh
dart pub get
dart run bin/sample.dart --api http://localhost:8787 --email you@example.com --password '...' \
  --key "$OPENROUTER_API_KEY" --message "Say hello"
```

`--email`, `--password` and `--key` are required. `--key` is an OpenRouter API key.

`--api` defaults to `http://localhost:8787`; use `https://api.casama.ai` for Casama Cloud.
`--model` picks the model (otherwise the server's default for OpenRouter keys), and `--message`
defaults to `Hello from an external app!`.

## Local packages

The `dependency_overrides` block in `pubspec.yaml` points `casama_sdk` and `casama_api` at the
local `dart/casama_sdk` and `dart/casama_api` packages in this repository. Delete that block to
use the published packages from pub.dev instead.

See [`bin/sample.dart`](bin/sample.dart) for the whole app.

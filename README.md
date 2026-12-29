# VariantGate CLI for Homebrew

Ask someone to approve a command from a phone or browser. Try a greeting before putting an agent behind a hook.

## Install

Review the [formula](Formula/variantgate.rb) before you install. If Homebrew asks for trust, you can limit it to this formula with `brew trust --formula clensh/variantgate/variantgate`. Then run the install again.

```sh
brew install clensh/variantgate/variantgate
variantgate --help
```

This is VariantGate’s own tap. Homebrew installs Node.js and checks the SHA-256 of the [bundled CLI](https://github.com/Clensh/variantgate-agent/blob/main/hooks/variantgate.mjs) at the release tag in the [formula](Formula/variantgate.rb). The help command works offline without an account. If you already have a command named `variantgate`, use one installation at a time.

## Deny a greeting, then approve it

```sh
variantgate login --name "Homebrew demo"
variantgate demo
```

Skip login if you already have a key. Otherwise, check the code in the browser against the terminal and connect a workspace you own. Login saves a key on this machine and replaces any previously saved key.

1. Open the inbox and deny the request. The demo exits with code 1 without printing the greeting.
2. Run `variantgate demo` again. Approve within two minutes to see `Hello from VariantGate!` and exit code 0.

Each attempt sends one real approval request. The only action is printing text. Installing the CLI leaves your agents’ settings alone.

[Use the CLI in a script](https://variantgate.com/docs/sdk?utm_source=homebrew&utm_medium=readme&utm_campaign=cli) · [Connect an agent](https://variantgate.com/docs/integrations?utm_source=homebrew&utm_medium=readme&utm_campaign=cli) · [Report a problem](https://github.com/Clensh/variantgate-agent/issues)

## Update or remove

Run `brew update` and `brew upgrade clensh/variantgate/variantgate` to update.

To retire the demo key, revoke it in your workspace and run `variantgate logout` to forget the local copy. Uninstalling alone leaves credentials in place.

```sh
brew uninstall clensh/variantgate/variantgate
brew untap clensh/variantgate
```

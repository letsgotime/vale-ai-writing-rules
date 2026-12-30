# Vale rules that catch AI writing tells, filler and brags

<p align="center"><img src="docs/images/hero.png" alt="Vale listing AI writing tells, filler and brags found in a test page, with the totals" width="100%"></p>

A free set of ten [Vale](https://vale.sh) rules that flag the habits that make writing read as machine written: stock phrases, corporate filler, brag lines, stray dashes and headlines that sound like slogans. Drop it into any docs, blog or marketing repo and it checks every pull request.

This is the rule set behind the copy checks at [Paddock20](https://paddock20.com), published so you can use it too.

## Quick start

Install Vale, then copy the `styles/AIWriting` folder into your own `styles` folder:

```bash
brew install vale
git clone https://github.com/letsgotime/vale-ai-writing-rules
cp -r vale-ai-writing-rules/styles/AIWriting your-repo/styles/
```

Add the style to your `.vale.ini`:

```ini
StylesPath = styles
MinAlertLevel = suggestion

[*.{md,markdown,txt,html}]
BasedOnStyles = AIWriting
```

Run it:

```bash
vale docs/ README.md
```

## What each rule catches

| Rule | Level | Flags | Example |
| --- | --- | --- | --- |
| `Tells` | warning | Stock phrases that mark generated text | delve, tapestry, look no further, it is important to note |
| `CorporateSlop` | warning | An adjective doing a number's job | robust, seamless, cutting-edge, game changer |
| `Intensifiers` | suggestion | Words that hedge before a claim or inflate after it | actually, truly, simply, basically |
| `Brag` | suggestion | First-person credit and kicker lines | "I built the whole thing", "That's the whole point" |
| `Swagger` | warning | Claims no one can back up | second to none, unparalleled |
| `Dashes` | suggestion | Em dashes and en dashes in prose | the long dash in the middle of a sentence |
| `Headlines` | suggestion | Headings that read as slogans | "Fix what matters." |
| `Plain` | warning | A plain word exists | utilize, in order to, prior to |
| `AmericanEnglish` | warning | British spellings | colour, optimise, centre |
| `StatusLabels` | warning | Staff notes left in public text | draft, TODO, placeholder |

Every rule is a short YAML file you can read in a minute. Delete the ones you disagree with and add your own.

## Use it in GitHub Actions

```yaml
- uses: errata-ai/vale-action@reviewdog
  with:
    files: docs
    fail_on_error: true
```

Raise or lower a rule in your `.vale.ini`, for example `AIWriting.Dashes = NO` if your house style allows dashes.

## Tests

```bash
bash tests/run.sh
```

The test runs every rule against a page of bad copy and confirms a clean page raises no alerts.

## Want it to rewrite, not only flag?

[RAIL Redline](https://github.com/letsgotime/rail-redline) is the free, open source editor that rewrites copy, checks every number and name against your draft, and prints a receipt.

## License

MIT. Made by [Paddock20](https://paddock20.com), a website design and development company in Nashville, TN. See [website development services](https://paddock20.com/website-development).

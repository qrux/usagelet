# Usagelet

A macOS menu bar pill that shows how much of your weekly Claude subscription
limit you have used, colored by your pace through the week.

> **Read this first**
>
> - **Live updates spend a little of your subscription.** To get a fresh
>   number, Usagelet runs Claude Code in the background with a one-word prompt
>   on the Haiku model. Each run uses under 1,000 Haiku tokens. On the default
>   schedule it runs from once an hour up to once every 30 seconds as you near
>   your weekly limit: an estimated 1,200 to 1,650 runs a week if your usage
>   tracks the limit closely, most of them in the last few percent. You can
>   set a fixed schedule instead. Live updates are off until you turn them on.
> - **It depends on something Anthropic does not document.** The number comes
>   from a `rate_limit_event` in Claude Code's output. That event is not part
>   of any documented interface. It can change or disappear in any Claude Code
>   update, and Usagelet will then stop showing a number.
> - **Usagelet is not made, endorsed or supported by Anthropic.**

## Install

With Homebrew:

    brew tap qrux/usagelet https://github.com/qrux/usagelet
    brew install --cask usagelet

Or download `Usagelet-<version>.zip` from this repo's Releases page, unzip it,
and move Usagelet to your Applications folder.

## What it needs

- macOS 13 or later.
- Claude Code installed and signed in to a Claude subscription.

## What it shows

- The pill: an asterisk and your weekly usage in whole percents, which is all
  Claude Code reports.
- The color: red past 85% used; orange when usage is ahead of the share of the
  week gone by; yellow when it is under that share by 5 points or less; green
  below that. A black pill with red text means you are nearly out: 96% or
  more as Claude Code reports it. Gray means there is no number yet.
- A second pill with the 5-hour number, only on plans that have a 5-hour limit.
- The menu: the full report with reset times, and the settings.

## Settings (in the menu)

- **Live Updates.** Off at first. Turning it on shows what it costs and asks
  you to confirm.
- **Refresh schedule.** Adaptive at first: the closer you are to the limit,
  the more often it checks. Or move the slider to a fixed schedule, from once
  a day to every 30 seconds.
- **How Refresh Works.** What the default schedule costs, in plain numbers.
- **Match the Claude App (+1).** On at first. Claude Code's figure has read one point under
  the usage panel in the Claude app, so Usagelet adds one point to match the
  panel. Turn it off to see the figure exactly as Claude Code reports it.

## Privacy

Usagelet reads no credentials and opens no network connection of its own.
Claude Code makes the request, signed in the way it always is. Usagelet keeps
only percentages, reset times and its settings, in
`~/Library/Application Support/Usagelet`.

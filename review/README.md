# VioletOS mission checks

The phone screenshots come from the installed Violet Agent 1.4.12 Preview running local developer images. Any host-rendered examples are labeled below. Each image is a separate file so the code changes stay free of binary fixtures.

## 338 · Mac Apps and Games search

These are the branch's Apps and Games views rendered in an isolated AppKit test host with a saved catalog and a failed network refresh. The field, keyboard commands, cards, detail sheets and local ranking use the proposed Mac sources. The installed app supplied the actual Converter package name and release receipt. The isolation harness used a stand-in for the unrelated Shield tokenizer. The signed app has no search field in these pages.

| Action | Apps · 480 pt | Apps · 920 pt | Games · 480 pt | Games · 920 pt |
| --- | --- | --- | --- | --- |
| Match directly below the field | [View](338/apps-480-match.png) | [View](338/apps-920-match.png) | [View](338/games-480-match.png) | [View](338/games-920-match.png) |
| Down selects the second match | [View](338/apps-480-down.png) | [View](338/apps-920-down.png) | [View](338/games-480-down.png) | [View](338/games-920-down.png) |
| Return shows details for the single match | [View](338/apps-480-detail.png) | [View](338/apps-920-detail.png) | [View](338/games-480-detail.png) | [View](338/games-920-detail.png) |
| No match in the saved catalog | [View](338/apps-480-none.png) | [View](338/apps-920-none.png) | [View](338/games-480-none.png) | [View](338/games-920-none.png) |
| Escape clears and restores browsing | [View](338/apps-480-cleared.png) | [View](338/apps-920-cleared.png) | [View](338/games-480-cleared.png) | [View](338/games-920-cleared.png) |

The featured Synth card remains searchable at [480 pt](338/apps-480-featured.png) and [920 pt](338/apps-920-featured.png). The host exercised result selection separately from installation. In the installed app, the regular gallery's Get and Open flow [launched Converter](338/installed-converter.png). In Preview, [5 km produced 3.10685596 miles](338/after-tap.png).

## 180 · Battery Monitor

[Home shortcut](180/from-home.png) · [Settings row](180/settings-scroll.png) · [Light history](180/history-light.png) · [Dark history](180/history-dark.png) · [Edge swipe back](180/edge-back.png)

The installed Preview changed from 85% to 78%. The graph shows a seven-point drop. Preview does not report voltage, current or temperature. These separate host fixtures exercise [a charging Faceplate device](180/battery-faceplate-light-charging.png) and [a discharging Studio device](180/battery-studio-dark-discharge.png).

In the combined release build, [Faceplate leaves a gap](180/final-resumed.png) while Settings is in the background. Opening Battery from the [Studio Settings search](180/studio-settings-battery.png) shows live simulated charge and history with missing sensors labeled.

## 201 · Home Search

[Radio match](201/final-match.png) · [Return opens Radio](201/final-open.png) · [Wi-Fi match](201/wifi-match.png) · [Wi-Fi settings](201/wifi-target.png) · [Converter match](201/converter.png) · [Converter running](201/converter-reopen.png)

A temporary note was [found by title](201/new-title.png) and [opened directly](201/new-open.png). A [body-only query](201/private.png) returned no note. The [deleted title](201/after-delete.png) no longer appeared. The Ask Violet action was never selected.

The same lookup in Studio shows [Radio in the Home drawer](201/studio-match.png) and [the selected Radio note](201/studio-note.png).

## 220 · Night Light

[Off](220/night-off.png) · [Adaptive without a sensor](220/final-adaptive.png) · [Pause](220/final-pause.png) · [Warm now](220/final-warm.png) · [Warm Notes](220/final-notes.png) · [Schedule and override retained across restart](220/reboot.png)

The restart image came from the earlier dark-theme pass. The final source also covers [Studio controls](220/night-studio-dark.png) and a trusted prompt [without](220/studio-allow.png) and [with](220/studio-allow-night.png) warmth in host fixtures. No physical Fogona display was tested.


The combined release build showed [Scheduled with automatic warmth](220/scheduled.png) and [the saved 20:15–06:45 interval, 78% strength and Adaptive pause after reboot](220/persisted-open.png). [Studio shows the same values with Night Light off](220/studio-night-open.png). All three are captures from the installed Preview.

# Store and Missions review captures

The phone screenshots come from the installed Violet Agent 1.4.12 Preview at 720 × 1600. The final combined phone build uses VioletOS 0a82311 plus the proposed changes. The examples below identify separate test fixtures. No physical handset was used.

| In Preview | What to look for |
| --- | --- |
| Search for “Sample Chopper” | [Before](search-before.png) offers to build an app. [After](search-after.png) finds Chopper in the same catalog. |
| Open Chopper before downloading | [Before](permissions-before.png) claims the app uses nothing. [After](permissions-after.png) reports that the listing has no permission details. |
| Search for “pixelstudio” | [Before](publishers-before.png) shows one repository. [After](publishers-after.png) shows both. With one installed, the [other listing](publisher-conflict.png) explains why it cannot take that package ID. |
| Update Chopper | [Review v0.2.0](release-review.png), then [cancel and keep v0.1.0](release-canceled.png). Repeating the review and approving it [saves the new receipt](release-installed.png). Both versions declare the microphone and loudspeaker. |
| Review Focus | An [explicit empty declaration](release-empty.png) has its own label. |
| Open Missions → OS | [The list](missions-os.png) shows two missions with no published reward alongside one worth 300 points. [The first issue](missions-detail.png) opens with its problem and goal. |
| Retry a failed refresh | A separate test build simulated the first HTTP failure. [The saved list stays visible](missions-retry.png). [Retry reaches GitHub](missions-recovered.png). The failure injection is absent from the submitted changes. |

## Host examples

- [Changed permissions](release-changed-fixture.png) uses the Store renderer with a simulated prior receipt. It illustrates a change from network access to the microphone. The two Chopper releases above have the same declarations.
- [Mac picker](mac-choices.png) and [Mac cards](mac-cards.png) use the proposed SwiftUI components in a separate host with saved public issue data. The installed Mac app was unchanged.

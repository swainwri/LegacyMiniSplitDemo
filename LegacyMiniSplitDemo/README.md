
# LegacyMiniSplitDemo

A **UIKit-only, storyboard-free Split View demo** designed to modernize legacy iOS apps while keeping compatibility with classic UIKit navigation patterns.

This project is based on **MiniSplitDemo**, but strips things back to clearly demonstrate **how and why** to remove storyboard dependencies and manually control Split View behavior for both iPad and iPhone.

---

## Why this project exists

Historically, many UIKit apps relied on:

- `Main.storyboard`
- `UIMainStoryboardFile`
- `UISceneStoryboardFile`

defined in **Info.plist**, with Split View behavior being largely implicit and system-driven.

That approach becomes limiting when:
- Migrating legacy projects
- Supporting modern navigation behavior
- Mixing UIKit with newer patterns (or Swift concurrency)
- Needing **full control** over how navigation stacks behave on iPad vs iPhone

This project demonstrates a **controlled, explicit UIKit architecture**.

While it uses storyboards (`Main_iPad` and `Main_iPhone`), it **removes all implicit storyboard loading** by UIKit.

There is:
- No `Main.storyboard`
- No storyboard references in `Info.plist`
- No automatic UI bootstrapping

Instead, storyboards are loaded **deliberately and conditionally** based on device idiom, giving full control over navigation and Split View behavior.
                                                                                                
This demo exists to show the correct modern UIKit pattern:
- No implicit storyboard loading
- No app-launch UI defined in `Info.plist`
- Explicit navigation and Split View setup in code
- Storyboards used intentionally, not magically
                                                                                                
---

## Removing storyboard dependencies

This project **removes all storyboard references** from `Info.plist`:

- ❌ `UIMainStoryboardFile`
- ❌ `UISceneStoryboardFile`

Instead, the root UI is created manually in `SceneDelegate`.

This avoids:
- Accidental storyboard loading
- Conflicting navigation stacks
- Hidden UIKit behavior that’s hard to reason about

👉 **If either of these keys remains**, UIKit may silently load a storyboard and override your programmatic setup.

---

## Why two navigation setups (iPad vs iPhone)

### iPad (Split View)

On iPad, the app uses:

- `UISplitViewController`
- Two independent `UINavigationController`s:
  - **Master navigation** (left)
  - **Detail navigation** (right)

This allows:
- Persistent master list
- Independent detail navigation stack
- Proper multi-column behavior

### iPhone (Collapsed)

On iPhone, Split View collapses automatically into:

- A **single navigation stack**
- Master pushes into detail
- Back navigation behaves naturally

UIKit handles this *if* the hierarchy is set up correctly.

This dual-path setup is **not optional**—it’s how Apple expects Split View apps to behave across size classes.

---

## Architecture overview

- **SceneDelegate**
  - Creates the window
  - Decides root controller
  - Owns Split View configuration

- **MasterViewController**
  - Drives selection
  - Pushes or displays detail appropriately

- **DetailViewController**
  - Independent navigation stack on iPad
  - Pushed view controller on iPhone

Everything is explicit. Nothing is magic.

---

## Known limitation (intentional)

❗ **Currently missing**:
- A way to retract / hide the master navigation
- A way to expand the detail navigation to full width

This is deliberate.

The demo focuses on:
- Correct structural setup
- Clean launch behavior
- Size-class correctness

Adding interactive column toggling (e.g. sidebar collapse/expand) would be the **next logical enhancement**, but is outside the scope of this minimal example.

---

## Who this is for

This project is useful if you are:

- Modernizing a legacy UIKit app
- Removing storyboard dependencies
- Struggling with Split View inconsistencies
- Supporting both iPad and iPhone properly
- Building a foundation before layering in SwiftUI or Swift 6 concurrency

---

## License

MIT

---

## Final note

This is intentionally **small and boring** — because boring UIKit code is *predictable*, *debuggable*, and *maintainable*.

That’s the goal.

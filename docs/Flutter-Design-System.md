# JustQlic Mobile — Flutter Design System

Single reference for UI work in `valuex-mobile`. Follow it for every new screen. If a Figma frame conflicts with this document, follow the protocol in section 6.1: this document wins by default, but the product owner is notified and must approve before anything is applied.

---

## 1. Sources of truth and precedence

| Source | Used for |
|---|---|
| **Figma Make app** (`tzrpUwfrR0SYeyKkv1p0co`) | Branding and look and feel: colour tokens (`src/styles/theme.css`), fonts, radii, component styling. React, converted to Flutter equivalents. |
| **Figma design file** "Just-Qlic--Copy-MyVersion" (`D1BtJ1lsMVRBLtUPBv1UIr`) | Per-page layout and exact measurements (428×926 frame). |

Rules:
- When a page exists in both, take layout from the design file and tokens (colours, fonts, gradient) from Make.
- When a page exists only in Make, follow Make.
- Conflicts between a Figma frame and this document are handled with the protocol in section 6.1, never by guessing.
- The product name is **JustQlic** and its domain is **justqlic.com**. ValueX remains the internal project name only. User-facing copy, consent, terms, notifications and logo labels use JustQlic. Make's "ValueX" text and wordmark are replaced by the JustQlic logo and name. The Dart package stays `valuex_mobile` and the Android code package stays `com.valuex.valuex_mobile`. The Android application ids are `com.justqlic.app` (prod), `.staging` and `.dev` (US-136); iOS keeps `com.valuex.valuexMobile`. Service subdomains require separate deployment configuration, not a branding-only replacement.

---

## 2. Tokens

All tokens live in `lib/core/theme/`. **Never use literal colours, font names, radii or standard spacings in widgets.** Screen-specific Figma pixel offsets (e.g. an illustration position) may stay as private constants in that screen.

### 2.1 Colours — `AppColors` (`colors.dart`)

Global tokens are prefixed `brand`. Screen-specific tokens use the screen name (`onboarding*`).

| Token | Value | Use |
|---|---|---|
| `brandBackground` | `#F4F6FF` | **Page background of every screen** (very light blue, from Make's `--background`) |
| `brandSurface` | `#FFFFFF` | Cards and outlined buttons only. Never a full-page background. |
| `brandSurfaceTint` | `#EEF0FF` | Input fill |
| `brandMuted` | `#E2E8FF` | Light tint of brand blue: `SingleToneButton` fill, progress track |
| `brandForeground` | `#0A0D1E` | Primary text |
| `brandMutedText` | `#5B6B82` | Secondary text, field labels, helper text, icons beside helper text |
| `brandPlaceholder` | `#5F6D83` | Placeholder text inside inputs (not for helper text or icons; use `brandMutedText`) |
| `brandOnPrimary` | `#FFFFFF` | Text on brand fills |
| `brandPrimary` | `#135CFF` | Brand blue, cursor, focus |
| `brandAccent` | `#C026D3` | Brand magenta |
| `brandLink` | `#1F5AE6` | Text links (Resend code, Change number). `brandPrimary` is only 4.2:1 on the page, this is 5.3:1 |
| `brandInstruction` | `#135CFF` | Instruction text that tells the user what to do first (the Sign Up terms hint). Owner-specified; it blinks when the locked control it explains is tapped, and does not blink when the system reduces motion |
| `brandBorder` | `#135CFF` at 12% | Input and card borders |
| `brandBorderFocused` | `#135CFF` at 30% | Decorative only; inputs now focus with a 2 px `brandPrimary` border |
| `brandOutline` | `#DEDEDE` | Decorative outlines only (no longer used for controls) |
| `brandControlBorder` | `#76839B` | **Edge of every control that must be seen to be found** (outlined buttons now; inputs, choices and pickers as their screens are reviewed). 3.4–3.8:1 on white, page and input fill |
| `brandDivider` | `#DCE4E8` | Divider lines |
| `brandError` | `#C81E1E` | Error text, icons and borders (5.1 to 5.7:1) |

Onboarding-only: `onboardingSkipBackground` `#E9E9FF`, `onboardingSkipText` `#4A4AE0`, `onboardingSubtitle` `#6F6B6B`, `onboardingDotActive` `#D708B7`, `onboardingDotInactive` `#0149FD`, `onboardingBackButton` `#E703B2`, `onboardingNextButton` `#0149FD`. The Skip text and subtitle colours are darker than Figma's `#5B5BF7` and `#8F8B8B` to reach 4.5:1 (approved 2026-10-07).

### 2.2 Gradient — `AppGradients.brand` (`gradients.dart`)

**One gradient app-wide:** blue `#135CFF` to magenta `#C026D3`, top-left to bottom-right. Use it for every gradient fill (primary buttons, progress bars). Do not add other gradients. The white fade over onboarding illustrations is a transparency fade, not a colour gradient.

### 2.3 Typography — `AppFonts`, `AppTextStyles` (`text_styles.dart`)

| Family | Use | Bundled weights |
|---|---|---|
| **Poppins** (`AppFonts.heading`) | Headings | 400, 500, 600, 700 |
| **DM Sans** (`AppFonts.body`) | Body, inputs, labels, hints, buttons, divider label, onboarding copy | 400, 500, 600, 700 |

Two families only. Do not add a third.

| Style | Spec |
|---|---|
| `heading1` | Poppins 28 / 38, w700 (onboarding titles) |
| `heading2` | Poppins 24 / 1.5, w700 (page titles) |
| `body` | DM Sans 16 / 1.5 |
| `input` | DM Sans 16 / 24, foreground (typed text and placeholder) |
| `bodySecondary` | DM Sans 14 / 20, muted |
| `label` | DM Sans 14 / 20 medium, letter spacing 0.4, muted (field labels) |
| `hint` | DM Sans 14 / 20, muted (helper text, timers; 12 px is for non-essential captions only) |
| `error` | DM Sans 14 / 20 medium, `brandError` (message under a field, always with an icon) |
| `link` | DM Sans 16 / 24 semi-bold, `brandLink` (tappable text; give it a 48 dp tap area) |
| `button` | DM Sans 16, w700, white; on `OutlinedIconButton` the colour is `brandForeground` |
| `dividerLabel` | DM Sans 14, w500, spacing -0.28 |
| `caption` | DM Sans 12 / 16 semi-bold, muted. **Badges, chips and tab labels only**, never body or helper text |
| `sectionTitle` | Poppins 16 / 24 semi-bold (a section of a page: Browse, Featured Deals) |
| `linkSmall` | DM Sans 14 / 20 semi-bold, `brandLink` (See All; give it a 48 dp tap area) |
| `cardTitle`, `cardPrice` | DM Sans 14 semi-bold foreground; DM Sans 16 bold `brandLink` (listing cards) |
| `onGradientStrong`, `onGradient` | DM Sans 14 bold and regular white, for the brand gradient header and dark promo cards |
| `promoTitle` | Poppins 18 / 24 semi-bold white (promo card heading) |

Inter, Outfit, Plus Jakarta Sans, General Sans and Parkinsans are not used.

### 2.4 Spacing, radius, sizes — `spacing.dart`

| Token | Value |
|---|---|
| `AppSpacing` xs / sm / md / lg / xl | 4 / 8 / 16 / 24 / 32 |
| `AppRadius` sm / md / lg / xl | 6 / 10 / 12 / 16 |
| `AppSizes.buttonMedium` | 56 (every button and text input) |
| `AppSizes.backButton` | 35.1 (Figma back button) |
| `AppSizes.minTouchTarget` | 48 (smallest tap area of any control; Material's 48 dp, which also covers iOS's 44 pt) |

Figma's 55 and 60 px buttons are normalised to 56. The onboarding Next button keeps its Figma radius of 7.

---

## 3. Assets

- Asset paths live in `AppAssets` (`lib/core/constants/app_assets.dart`). Do not hardcode paths in widgets.
- Icons and illustrations are the **exact files exported from Figma**. Never hand-draw an SVG or edit exported bytes. Figma asset URLs expire in about 7 days, so download and commit them.
- SVG icons render with `flutter_svg`.
- Approved L1 artwork (2026-11-11): all 39 root categories use full-color, photorealistic
  product illustrations through the shared `CategoryIcon` atom. Search, Home and the Home
  category list use the same bundled assets. All 907 L3 categories have reviewed product
  artwork; L2 and unmapped future categories retain curated Flutter Material glyphs.
  Listing photos and non-category Figma assets are unchanged.

### Category icon maintenance

L1 paths and Home alias mappings live in `AppAssets.l1CategoryArtwork` and
`AppAssets.homeCategoryArtworkCodes`. Only explicit root codes or Home IDs select an image;
names never opt into L1 artwork, so a leaf named "Toys" cannot inherit a root illustration.
L3 artwork is selected only by an exact leaf code from `AppAssets.l3CategoryArtwork`;
names and parent IDs never substitute an L1 or another leaf's illustration.
Unknown IDs keep the existing glyph resolution and parent fallback.

User-approved 256px WebP derivatives (quality 85, method 6) live in
`assets/images/categories/l1/` and work offline. They are generated from the approved
1024px PNGs with Lanczos downsampling, without cropping, recoloring or changing subjects.
This explicitly supersedes the original exact-PNG bundling policy for L1 artwork only.
The 39 bundled derivatives total 251,532 bytes (245.64 KiB), down from
47,892,853 bytes (45.67 MiB); originals are retained outside the runtime bundle.
`CategoryIcon` bounds decoding to the tile's physical pixel size (maximum 256px)
rather than holding full-size decoded images for 48dp tiles.
Artwork fills the existing rounded square without tinting. Flutter reports missing/invalid
assets normally; do not hide packaging failures behind a silent fallback.

Source: [approved Figma artwork](https://www.figma.com/design/MBdXT0qyBFGa6kJRoZHDpD).
[Provenance CSV](../.figma/l1-artwork.csv) maps every taxonomy code to its asset basename,
Figma node, generated asset ID, original/derivative SHA-256 hashes and compression metadata.
[Figma mapping](../.figma/mapping.json) records the
representative image atom (`1:2`) used for implementation; the other nodes share that
rendering pattern. Asset URLs expire. Exact originals are preserved in the separate
L1 original archive and in repository history at commit `ebbf6ed`, under
`assets/images/categories/l1/<basename>.png`; do not re-add them to the app bundle.
To reconstruct a download URL while valid, use
`https://www.figma.com/api/mcp/asset/<assetId>.png`.

Legacy Home aliases retain representative roots for compatibility: electronics -> TV/audio,
laptops -> computers, vehicles -> cars, fashion -> men's fashion, appliances -> small/home
appliances. Home now renders real taxonomy codes, not these sample IDs. Each actual L1 root,
including women's fashion and large appliances, retains its own distinct illustration.

Home and Search share `categoryChildrenProvider` and the backend's taxonomy IDs, names and
ordering. Home shows the first five `POPULAR` roots; More requests `ALL` roots (no local cap).
Both Home entry points use `openCategory` to open the selected root already expanded in the
Search browser, not a keyword search. Real Estate retains Buy/Rent/Lease selection before
listing results. Loading, empty and retry states never substitute sample categories.
Home pull-to-refresh invalidates the popular and all-root queries.
Guest browsing is read-only: only `GET /categories/children` is public, and that request sends
no bearer token or refresh attempt. Guests may open Home, More and the category browser;
tapping search or listing results requires sign-in. Listing search, suggestions, listing forms,
account APIs and all write operations retain authentication.
Promos, featured listings and cart counts remain sample data; this does not migrate those features.

`tool/generate_category_icons.py` contains the curated family assignments and exact leaf overrides.
It reads the master taxonomy from the sibling Documents repository and generates
`lib/core/theme/category_icon_catalog.g.dart` (39 L1 codes, 157 L2 path codes, 907 L3 codes,
plus Home aliases). Parent codes follow the backend's `TaxonomyCodes` normalization.
Use explicit mappings, not substring guesses; related variants may share a glyph.

After a taxonomy or icon assignment change, from the mobile repository:

```bash
python3 tool/generate_category_icons.py
dart format lib/core/theme/category_icon_catalog.g.dart
python3 tool/generate_category_icons.py --check
flutter test test/core/widgets/category_icon_test.dart
flutter test test/core/widgets/l1_category_artwork_test.dart
```

The artwork test checks all 39 WebP files (256px, at most 30 KiB each), source provenance
and Home aliases, rejects duplicate original PNG packaging and L2/L3 image leakage, and
compares a 48dp tile contact sheet against its golden. After an approved artwork change,
update that golden with `flutter test --update-goldens test/core/widgets/l1_category_artwork_test.dart`
and inspect it before accepting.

The generated catalog is committed, so normal app builds do not need Python or Documents.
Unknown future leaves inherit a parent glyph; unknown roots use a neutral category symbol.
Icons are decorative; accessible category names and tap targets belong to their surrounding tiles.

### L3 artwork rollout

Completed on 2026-11-12: **907/907** taxonomy leaves have distinct bundled artwork,
with zero pending entries. The WebPs total **4,559,130 bytes (4.35 MiB)**;
the largest is **14,870 bytes**, below the 30 KiB per-image limit.

The approved L3 style uses product-specific, photorealistic cutouts on pale pastel
backgrounds, with the same 256px WebP quality 85/method 6 encoding as L1.
Only reviewed assets are bundled in `assets/images/categories/l3/`.
The shared `CategoryIcon` atom is reused; no new UI primitive or navigation is introduced.
Search leaf images are **64dp** (192 physical pixels at 3x), while Home L1 shortcuts are
48dp. Decode dimensions remain bounded by the 256px source.

[L3 provenance and coverage](../.figma/l3-artwork.json) records exact taxonomy paths,
marketplace restrictions, admin flags, Figma nodes, original/derivative hashes,
encoding and review notes. Its `readyCount` and `pendingCodes` are authoritative
rollout progress: do not claim all 907 categories are illustrated until the completion
check passes. Pending entries intentionally retain existing product glyphs.
This manifest is asset metadata, not permission to display disabled/restricted categories;
the backend still supplies the category tree.

Original PNGs stay in the separately preserved artwork archive, not the app bundle.
Similar categories still need visible/accessibility labels; broad "Other" subjects
are representative, not exhaustive. The approved foldable sample is clamshell-style.
Clear/ivory products and thin silver tools have lower contrast at small sizes.
Real-estate miniatures and service/land-use categories rely on labels; artwork does not
represent actual listings, zoning, or floor plans. Medical and machinery illustrations
are not clinical, engineering, or safety specifications.
Figma asset URLs in provenance are download records only, never runtime requests.

Import each verified production batch and validate from the mobile repository:

```bash
python3 tool/generate_category_artwork.py --import-manifest /path/to/production-manifest.json
python3 tool/generate_category_artwork.py --check
flutter test --no-pub test/core/widgets/l3_category_artwork_test.dart
```

The importer verifies original and derivative hashes before copying, rejects conflicting
replacements, duplicate images, unreviewed entries, unknown codes and wrong taxonomy paths,
and generates `lib/core/constants/l3_category_artwork.g.dart`. Every asset must be at most
30 KiB. Flutter tests decode every bundled derivative at 256px and 192px, test the actual
64dp Search grid with large text, labels and taps, and compare the approved 24-image golden.
Use `--check --require-complete` as the final 907-category completion gate.

### 3.1 Logo — one place to change

- Every screen shows the logo through `BrandLogo` (`lib/core/widgets/brand_logo.dart`), which reads `AppAssets.logo` = `assets/images/logo.png`.
- **To swap the logo:** replace `assets/images/logo.png` (keep the path). When the designer's transparent logo arrives, also set `BrandLogo`'s default `blendWith` to `null`.
- The current PNG has an opaque white backdrop, so `BrandLogo` multiplies it into the page colour (`blendWith`, default `brandBackground`). On a white surface pass `blendWith: null`.

---

## 4. Components

Shared widgets live in `lib/core/widgets/`. Reuse them; extract a new shared atom for any generic button, input or icon, even on its first use.

| Widget | Tier | Use |
|---|---|---|
| `BrandGradientButton` | atom | **Primary action.** Brand gradient, 56 high, radius 16, DM Sans 16 bold, glow. |
| `SingleToneButton` | atom | **Secondary action.** Same size, radius and type as the primary, on a light tint of brand blue (`brandMuted`) with `brandForeground` text. |
| `OutlinedIconButton` | atom | **Alternative sign-in or action with a leading icon** (Google, Guest). White, `brandControlBorder` border, radius 10, DM Sans 16 bold in `brandForeground`. The label wraps to a second line at large text. |
| `AppButton` | atom | **Generic utility button** (Retry, dialogs, forms outside the main flow). Solid `brandPrimary` (the gradient's blue end), outlined variant, loading state. |
| `SquareBackButton` | atom | **Canonical back button** (Figma rounded square, 48×48 tap area). Use on every page that goes back. |
| `OnboardingNavButton` | atom | Onboarding next (radius 7) and back (radius 12) controls. 45 px drawing inside a 48 dp tap area; requires a `label` for screen readers. |
| `BrandLogo` | atom | The logo |
| `CategoryIcon` | atom | Bundled category glyph on the brand tint; code mapping first, then exact name alias, then parent/neutral fallback. Shared by Search and Home category surfaces. |
| `AppTextField`, `ErrorView`, `LoadingIndicator` | atoms | Generic building blocks themed from `AppTheme` |
| `OtpInput` | molecule | Six-digit code drawn as boxes over one real text field (paste, autofill, backspace). Boxes use the input tint and `brandControlBorder`; the current box and errors use 2 px `brandPrimary` and `brandError` borders. Boxes grow with the text size. Screen readers hear the typed digits. Give it a new `key` to empty it. |
| `FieldError` | atom | **The one way to show a form error:** error icon plus `error` text in a live region. Use it under every field and OTP input. |
| `ProtectedScreen` | utility | Wraps a screen that must block screenshots (Aadhaar now; payment, escrow and bank details later). Reference counted through `ScreenProtectionService`. |
| `AppImage` | atom | An image from an asset path or a network URL (cached) with a neutral fallback; decorative, so the control that holds it carries the label. Pass `cacheWidth` for large images in lists. |
| `CountBadgeIconButton` | atom | Round translucent icon button for the brand gradient, 40 px drawing in a 48 dp tap area, with a white dot when there is something new. The label carries the count ("Cart, 2 items"). |
| `BrandBottomNav` | organism | Main navigation: Home, Search, a raised gradient Sell button, Chats, Profile. The current tab is shown by colour and a short gradient bar, and announced as selected. Labels grow up to 1.4x text size only (five tabs share the width); each tab is announced by its full label. |

Auth feature widgets (`lib/features/auth/presentation/widgets/`): `AuthFormScaffold` (back, logo, title, scrolling content, fixed bottom actions; used by every registration and sign-in step), `OtpVerificationView` (mobile, email and sign-in codes), `AuthSwitchPrompt` (footer line that switches between sign up and sign in: prompt text plus a 48 dp link), `AadhaarNoteCard` (tint card with `brandAccent` icon), `GenderSelector` (optional on Sign Up: tapping the selected choice again clears it; three equal choices, stacked one per line at large text; selected = `brandPrimary` 2 px border on `brandSurfaceTint`; unselected `brandControlBorder`; takes an `errorText`), `StatePickerField` (field-style row opening a list sheet; kept for the shared address component, no longer on Sign Up), `AvatarImage` and the avatar picker sheet.

### 4.1 Button rules for new screens

- Use only the widgets above. **Do not create a new button style or a per-screen variant.**
- One primary (`BrandGradientButton`) per screen. A second action next to it uses `SingleToneButton`. Alternative methods use `OutlinedIconButton`. Use `AppButton` only for generic utility actions.
- All buttons are at least 56 high and grow when the label wraps at large text (never truncate a label). `onPressed: null` (shown at 40% opacity) is only for "busy" (`isLoading`) or a state the screen already explains. **Never dim a button with no visible reason**: keep it enabled and show the error under the field on tap (see the form error rule below). A loading button keeps its label for screen readers.
- Button labels use sentence case ("Create an Account", "Sign In"), not UPPERCASE.
- Only `brandPrimary` and `brandAccent` (the two ends of the brand gradient) may be used as button colours.
- Placement: bottom-anchored actions respect the safe-area inset; stacked buttons are separated by `AppSpacing.sm` to `AppSpacing.md`.

Feature widgets: `OnboardingSlide`, `OnboardingDots` (one dot per page), `OnboardingNavButton`, `LabeledDivider`, `MobileNumberField` (+91 prefix, 10 digits).

Home feature widgets (`lib/features/home/presentation/widgets/`): `HomeHeader` (gradient header: location, cart and bell buttons, search bar with photo search), `PromoCarousel` and `PromoCard` (dark `brandForeground` card, text and a `BrandGradientButton`; swipeable, dots only when there is more than one; cards are at least 232 high and grow with the text), `CategoryRow` and `CategoryTile` (first five categories scroll sideways, More stays in view; the tile is as wide as the text needs), `ListingCard` (announced as one button with title, price, city, rating, condition and Boosted; edge `brandControlBorder`; the condition chip sits on `brandSurfaceTint` in `brandForeground` text, so condition is told by words, not by a colour), `SectionHeader` (heading plus optional See All), `CarouselDots`, `LocationPrompt` (shown at the top of Home until a place is known), the location sheet (exactly two options, "Use my current location" and "Use my saved location"; no address entry) and the saved-location pop-up (saved addresses as name plus full address, built from existing dialog, card and 48 dp row styles). Two-column listing grids are rows of two equal-height cards, never a fixed-height grid, so they grow with the text size.

Inputs inherit `InputDecorationTheme` from `AppTheme`: tint fill, 12 px radius, 1 px `brandControlBorder`, 2 px `brandPrimary` when focused, 2 px `brandError` on error. Do not restyle them per screen.

**Form error rule:** show an error under the field with `FieldError` (14 px `error` style, an icon, live region), not in a snackbar, and keep it until the user edits the field. Scroll it into view at large text. For a plain `TextField` pass `InputDecoration(error: FieldError(text: ...))`; the theme then draws the red 2 px border (see `SignupEmailScreen`). Snackbars are for passing messages only. A submit button stays enabled; tapping it with invalid input shows the error (see `SignupMobileScreen`). Each field also announces its label to screen readers. When a form can fail below the fold, scroll its first message into view with `Scrollable.ensureVisible` (see `AadhaarScreen`).

---

## 5. Layout rules

- Design basis is the 428×926 Figma frame. Scale horizontal artwork with screen width and keep text at fixed sizes.
- **Every screen has the `brandBackground` (`#F4F6FF`) full-screen background.** It comes from `scaffoldBackgroundColor` in `AppTheme`, so do not set a page colour on a `Scaffold`, and do not use white or any other full-page colour (including Figma frames drawn on white). Fades and overlays over artwork must end in `brandBackground`.
- Images with an opaque white backdrop (logo, illustrations) are multiplied into `brandBackground` until transparent assets are supplied.
- Anchor bottom content (buttons, CTAs) to the bottom using Figma offsets, and always add the system safe-area inset.
- Respect `SafeArea` at the top; do not draw under the status bar unless the design requires it.
- Page side padding is 24 (`AppSpacing.lg`) on Make-based pages and 21.5 on the Figma Create Account page.
- Do not use fixed heights for text that can wrap. Use a minimum height and let text grow (the old onboarding fixed boxes are gone). Scrolling pages must still reach every control at 200% text.

---

## 6. Figma to Flutter workflow

1. Read the target node with the Figma tools and load the `nova-figma-to-code` skill first. Read the Make source for branding.
2. Map colours, fonts, radii, spacing and component styles to the tokens and components in this document. If anything conflicts or has no token, stop and follow section 6.1 before writing code for it. Then run the compliance pass in section 7.1 on the frame **before** writing code: a Figma colour, size or control that fails it is a conflict.
3. Reuse existing components. Classify every new element (atom, molecule, organism, template, page).
4. Download exact assets with `curl`; register paths in `AppAssets`.
5. Record the node in `.figma/mapping.json` (path, tier, content hash). On a revisit, check for drift and ask before overwriting.
6. Add the screen to `test/all_screens_accessibility_test.dart` and `test/screen_headings_test.dart`, and a row to `test/core/theme/contrast_test.dart` for any new colour pair. Run `dart format`, `flutter analyze` and `flutter test`. Verify on the Android emulator and iOS simulator with screenshots.
7. Branch from `main` (`feature/<kebab-case>`), open a PR to `main`. List every conflict found and the decision taken in the PR description.

### 6.1 Conflicting design tokens (mandatory protocol)

Applies to every new screen or change taken from the Figma design file or the Figma Make app.

**What counts as a conflict:** a Figma frame uses a colour, gradient, font family, font size or weight, radius, spacing, control height, shadow, icon style, button style, back button or other component that differs from this document, or uses a value for which this document has no token.

**Rule:** this document is the source of truth. The default resolution is always to implement the screen with the token or component defined here, not with the Figma value.

**Process (do not skip steps):**
1. **Detect.** Compare every colour, font, radius, size, spacing and component in the frame with sections 2 and 4 before writing code.
2. **Notify.** Send the product owner a conflict report (template below) for all conflicts found in the screen, in one message. Do not write code for the conflicting elements yet; non-conflicting parts of the screen can proceed.
3. **Wait for approval.** Nothing is applied or updated until the product owner replies with a decision per conflict. Silence is not approval.
4. **Apply** exactly the approved decision (below).
5. **Record.** Add the decision to the decision log (section 11) and, if a token changed, update the tables in this document in the same PR.

**Decisions the owner can choose per conflict:**

| Decision | Meaning |
|---|---|
| **A. Use the document token** (default, recommended) | Implement with the existing token or component. The Figma value is ignored. |
| **B. Approve an exception** | Keep the Figma value on that screen only. It is logged as an exception and does not become precedent. |
| **C. Change the design system** | Update the token or component here (value, new token or removal), then update every usage in the app, so the whole app stays consistent. |

Changing, adding or removing a token or shared component (decision C) is a design-system change: it always needs explicit approval, must be done in the same PR as the document update, and must keep one gradient, two font families and the button set from section 4.

**Conflict report template:**

| Screen / node | Element | Figma value | Document token or component | Proposed resolution | Visual or accessibility impact |
|---|---|---|---|---|---|
| e.g. Sign In, `3:286` | Primary button | 60 px high, radius 12, uppercase | `BrandGradientButton` (56, radius 16, sentence case) | A. Use document token | Button is 4 px shorter |

**Not a conflict (proceed without asking):** layout, positions, copy, illustrations and anything that already maps exactly to a token or component here.

---

## 7. Accessibility

Target: **WCAG 2.2 AA** for all screens in the first release.

| Area | Rule |
|---|---|
| Text contrast | Body text at least 4.5:1; large text (24 px, or 18.7 px bold) at least 3:1; UI components and icons at least 3:1 |
| Tap targets | At least `AppSizes.minTouchTarget` (48×48 dp, CODING_STANDARDS 3.4). When the visual is smaller (Back 35 px, Skip pill 31 px high, onboarding arrows 45 px) keep the drawing and extend the tap area: a `SizedBox` of the minimum size with an opaque `GestureDetector`, plus `Semantics(button: true, label: ..., onTap: ...)`. |
| Text scaling | Layouts must work at 200% system font size: no clipping, scrollable pages, no fixed-height text boxes (use a minimum height and let text grow). Text laid over an illustration gets a solid backing when the text is enlarged (see `OnboardingSlide`). |
| Screen readers | Every interactive element has a semantic label (icon-only buttons must pass a `label`); screen titles and section titles are marked `Semantics(header: true)`; page indicators say "Page x of y"; decorative images are excluded; logo uses the label "JustQlic"; a standalone spinner says "Loading" (`LoadingIndicator`), a button spinner keeps the button label; every text field announces its label |
| Focus and keyboard | Logical focus order; visible focus; inputs use correct `keyboardType` and autofill hints |
| Motion | Respect reduce-motion: wrap every animation duration in `motionDuration(context, ...)` (`core/utils/motion.dart`); never pass a zero duration to `animateToPage` or `nextPage`, jump instead. The splash bar is shown full, onboarding changes page at once. |
| State | Never rely on colour alone to show errors or selection |

Contrast of the current colour pairs (calculated):

| Pair | Ratio | Result |
|---|---|---|
| `brandForeground` on `brandBackground` | 17.9 | Pass |
| White on `brandPrimary` | 4.51 | Pass |
| White on `brandAccent` | 4.71 | Pass |
| `brandMutedText` `#5B6B82` on `brandBackground` | 5.03 | Pass (was 4.41) |
| `brandMutedText` on `brandSurfaceTint` | 4.79 | Pass (was 4.20) |
| `brandError` `#C81E1E` on `brandBackground` / white / input fill | 5.32 / 5.74 / 5.07 | Pass (was 3.49) |
| Skip text `#4A4AE0` on `onboardingSkipBackground` | 5.25 | Pass (was 4.10) |
| `onboardingSubtitle` `#6F6B6B` on `brandBackground` | 4.88 | Pass (was 3.12) |
| `brandPlaceholder` `#5F6D83` on `brandSurfaceTint` / `brandBackground` | 4.63 / 4.87 | Pass (was 2.26) |

All text colours reach 4.5:1 (links use `brandLink`; do not use `brandPrimary` for text). `test/core/theme/contrast_test.dart` holds the contrast checks; add a row there for every new colour pair.

New registration controls (gender choices, show/hide, resend and change links, avatar tiles, switch) are 44 dp or larger. The inline "Terms and Conditions" link inside a sentence is smaller; it is the only exception.

**Enforced by tests (US-110):** `test/all_screens_accessibility_test.dart` runs Flutter's tap target (Android 48 dp, iOS 44 pt), label and text contrast guidelines on every screen; `test/screen_headings_test.dart` checks headings; `test/reduce_motion_test.dart` checks reduce motion. **Add every new screen to the first two.** A screen that fails them does not merge.

### 7.1 Compliance pass for every screen imported from Figma

These are the rules behind the 20 findings of the US-110 UI review (`App UI review findings.md`). Apply them to every frame before coding. Figma values that fail them are conflicts (section 6.1); the default is the document token.

| Finding | Check on the Figma frame | Do this in Flutter |
|---|---|---|
| G1 to G5 colour | Every text colour against its background: 4.5:1 for text (3:1 for 24 px or 18.7 px bold and larger). Typical Figma failures: light grey subtitles, light blue links, pastel placeholders, red `#EF4444` errors | Use `brandMutedText`, `brandPlaceholder`, `brandLink`, `brandError`; never `brandPrimary` for text. Add a `contrast_test.dart` row for any new pair |
| G6 control edges | Fields, chips, pickers, cards and outlined buttons drawn with a faint or no border | `brandControlBorder` (3:1) edge, 2 px `brandPrimary` focus, 2 px `brandError` error. Inputs inherit this from `AppTheme`; do not restyle |
| G7, G8 buttons | Disabled or dimmed buttons, colours beyond the gradient ends | Only the button set in section 4. Dim only when busy or when the reason is shown |
| G9, G11 type | Text under 14 px for anything important (errors, hints, timers, dates), copied inline styles | Use `AppTextStyles` (`error`, `hint`, `label`, `link`, `input`). 12 px only for non-essential captions |
| G10, G12 large text | Fixed-height text boxes, text laid over images, rows that will not wrap | Lay out at 200% in English and Hindi: minimum heights, wrapping labels, scrolling pages, a solid backing behind text over illustrations. The Hindi heading line height still needs a visual check |
| G13 to G15 touch | Any control drawn under 48×48 (back, skip, links, icons, chips) | `AppSizes.minTouchTarget` tap area around the unchanged drawing; the inline legal link in a sentence is the only exception |
| G16, G17 screen reader | Icon-only controls, page dots, titles, spinners | A `label` on every control, `header: true` on titles and section titles, "Page x of y", a loading label |
| G18, G19 errors | Errors shown in a snackbar or dialog, submit buttons dimmed until valid | `FieldError` under the field (icon plus text, live region), scrolled into view, kept until the user edits; the submit button stays enabled and validates on tap. Snackbars only for passing messages |
| G20 motion | Animations, progress bars, auto-scrolling | `motionDuration(context, ...)`; no animated change when the system asks for reduced motion |

Not yet covered: route transitions and reduce motion, a maximum text scale (layouts are tested to 200%), and a TalkBack and VoiceOver check on real devices.

**New screen checklist:** tokens only; 48 dp tap areas; every control labelled; title and section titles marked as headings; errors under the field with `FieldError`, submit buttons enabled with validation on tap, the first message scrolled into view; text laid out at 200% in English and Hindi; animations through `motionDuration`; a row in `contrast_test.dart` for any new colour pair; strings in both ARB files.

---

## 8. Dark mode

**Current state:** light only. Widgets read static colours from `AppColors`. Make's `.dark` block is the default shadcn palette, not branded, and the Figma design file has no dark frames.

**Target architecture (build now, ship dark later):**
1. Define colours by **role** (background, surface, foreground, mutedText, primary, border and so on), not by hue. The `brand*` names already map to roles.
2. Expose them through a `ThemeExtension` (`BrandColors`) with a light and a dark instance, plus a `context.colors` accessor. Widgets stop reading `AppColors` constants directly.
3. Build `AppTheme.lightTheme` and `AppTheme.darkTheme`; set `themeMode: ThemeMode.system`.
4. Keep one gradient and one logo; supply dark variants of the logo and illustrations through `AppAssets` (the current logo's white backdrop will not work on dark).
5. Add golden tests for key screens in light and dark.

**Release recommendation:** ship **light mode with accessibility first, and dark mode in the release after**, but do step 1 to 3 (the role-based architecture) now.
- Dark needs design work that does not exist: dark frames, dark logo and illustration variants, and a branded dark palette that meets contrast.
- Accessibility is required at launch and applies to light mode anyway; dark mode is not.
- Doing both together doubles design review and QA across every screen during the highest-churn period.
- Retrofitting role-based colour later across all screens is the expensive part, so it is done now while the app has few screens.

---

## 9. Do and don't

Do:
- Use tokens, `AppAssets`, `BrandLogo` and shared widgets.
- Use the Figma rounded-square back button.
- Add semantics to every new interactive element.
- Report every Figma conflict with this document and wait for approval before applying or changing a token (section 6.1).

Don't:
- Hardcode colours, font names, radii, spacings or asset paths.
- Add a second gradient.
- Set a page background on a `Scaffold` or use a white or other full-page colour.
- Use Inter, Outfit, Plus Jakarta Sans, General Sans or Parkinsans.
- Create a back button, input or button style per screen.
- Show a form error only in a snackbar, or disable a submit button without saying why.
- Use a control smaller than 48×48 dp, text under 14 px for errors or hints, or a text colour below 4.5:1.
- Use a fixed-height box for text that can wrap, or an animation that ignores reduce motion.
- Hand-draw icons or edit exported assets.
- Silently copy a Figma value that conflicts with a token, or silently change a token.

---

## 10. Open items

| Item | Owner |
|---|---|
| Transparent JustQlic logo | Designer |
| Transparent Create Account illustration (faint edge lines show on `brandBackground` today) | Designer |
| Confirm the darker colours chosen in US-110 (muted text, placeholder, error, link, onboarding, control border) and update Figma | Designer |
| Clean export of the onboarding screen 4 illustration (baked-in status bar) | Designer |
| Native-speaker review of the Hindi strings in `lib/l10n/app_hi.arb` | Product |
| Final avatar artwork (placeholders drawn from icons today; US-003) | Designer |
| Figma frames for the Sign Up form, gender choices, avatar picker and OTP boxes (built from tokens without a design) | Designer |
| Role-based `ThemeExtension` and dark theme | Engineering |
| Page transitions between routes do not yet respect reduce motion (GoRouter default transitions) | Engineering |
| Real listing photos: the Sony camera card uses the Cameras category picture because the Figma image was broken; all Home images and the promo are sample content | Designer, Product |
| The small shield icon after the Good and Excellent condition chips in Figma has no stated meaning, so it is not built. Confirm what it should say (for example a verified seller) | Product |
| Promo cards: content (title, text, image, target, dates) is created by the product team before launch; one sample card is shown today | Product |
| Home needs backend endpoints for categories, the home feed and promos (a mock repository supplies them today) | Engineering |
| Native-speaker review of the new Home strings in `lib/l10n/app_hi.arb` | Product |

---

## 11. Decision log

Decisions taken so far. Add a row for every approved conflict resolution (section 6.1).

| Date | Screen or area | Conflict | Decision |
|---|---|---|---|
| 2026-10-04 | Gradients | Make auth screens and Figma Create Account used different gradients | **One gradient app-wide:** `AppGradients.brand` (blue to magenta) |
| 2026-10-04 | Primary and secondary buttons | Figma Create Account used 60 px, radius 12, Plus Jakarta uppercase buttons | `BrandGradientButton` (primary) and `SingleToneButton` (secondary), 56 px, DM Sans bold |
| 2026-10-04 | Back button | Figma rounded square vs Make arrow plus text link | `SquareBackButton` everywhere |
| 2026-10-04 | Fonts | Make: Outfit and Plus Jakarta Sans; Figma: Poppins and General Sans | **Poppins** (headings) and **DM Sans** (everything else) only |
| 2026-10-04 | Brand name and logo | Make shows a "ValueX" wordmark | JustQlic logo and name through `BrandLogo` |
| 2026-10-04 | Button colours | Separate colour per screen | Only `brandPrimary` and `brandAccent` (the gradient's ends) |
| 2026-10-04 | Page background | Splash, mobile entry and Make's app shell use `#F4F6FF`; Figma Create Account and onboarding frames are white | `brandBackground` `#F4F6FF` on **all** screens; onboarding fade ends in `brandBackground` |

| 2026-10-06 | OTP boxes, gender choices, date of birth field, state picker, avatar picker, Aadhaar note card, development banner | No Figma design | Built from existing tokens only (no new colour, font or radius) and approved to build; **screenshots still to be reviewed by the product owner** |
| 2026-10-06 | Avatars | Final artwork not available | Placeholder avatars drawn from Material icons on brand-tinted circles; male-looking `avatar-01..04`, female-looking `05..08`, neutral `09..12`; ids unchanged when artwork arrives |
| 2026-10-06 | Hindi text | DM Sans has no Devanagari glyphs | `AppFonts.bodyFallback` uses Poppins, which has Devanagari; no new font |
| 2026-10-06 | Back button size | Figma 35 px against the 44 dp standard | **Approved: enlarge.** `SquareBackButton` has a 44×44 tap area around the unchanged 35 px visual (content below moves down about 9 px) |

| 2026-10-07 | Onboarding colours | Figma subtitle `#8F8B8B` (3.1:1) and Skip text `#5B5BF7` (4.1:1) fail contrast | **Approved: darken** to `#6F6B6B` (4.9:1) and `#4A4AE0` (5.3:1) |
| 2026-10-07 | Touch targets | 44 dp minimum is below Material's 48 dp | **Approved: 48 dp** (`AppSizes.minTouchTarget`); CODING_STANDARDS 3.4 updated; back button tap area grows from 44 to 48 |
| 2026-10-07 | Onboarding Skip, Next and Back | Drawings of 31 and 45 px are below 48 dp | **Approved:** drawing unchanged, tap area 48 dp; Skip text 14 px medium |
| 2026-10-07 | Onboarding at 200% text | Fixed-height text boxes clipped the copy | **Approved:** boxes grow with the text and the copy gets a solid backing over the illustration when text is enlarged |

| 2026-10-08 | Create Account outlined buttons | Border `#DEDEDE` was 1.25:1 against white and the page | **Approved:** new `brandControlBorder` `#76839B` (3.4 to 3.8:1) |
| 2026-10-08 | Shared buttons at large text | Fixed 56 px height cut the Google and Guest labels at 200% | **Approved:** buttons keep a 56 dp minimum and grow; labels wrap instead of being truncated |

| 2026-10-08 | Secondary, placeholder and error colours | `#64748B` (4.2:1), `#94A3B8` (2.3:1) and `#EF4444` (3.5:1) fail contrast | **Approved:** `brandMutedText` `#5B6B82`, `brandPlaceholder` `#5F6D83`, `brandError` `#C81E1E` |
| 2026-10-08 | Input look and text sizes | Input edge 1.2:1; 12 px helper and label text; 14 px typed text | **Approved:** inputs use `brandControlBorder` with a 2 px focus and error border; `label` and `hint` 14 px; `input` 16 px |
| 2026-10-08 | Mobile entry behaviour | Send OTP was disabled with no reason; errors went to a snackbar | **Approved:** Send OTP stays enabled and shows an inline error under the field; server errors also show inline |

| 2026-10-08 | Mobile and email OTP | Box edge 1.2:1; verify dimmed without a reason; links 4.2:1 and 44 dp; digits clipped at 200%; typed digits not announced; old digits left after Resend | **Approved:** `brandControlBorder` edges, Verify stays enabled and asks for six digits, `brandLink` text and 48 dp links, boxes grow with text, digits announced, boxes empty after Resend |

| 2026-10-08 | Email entry | Same gaps as mobile entry | **Approved:** same pattern: inline `FieldError`, Send OTP stays enabled, field label announced |

| 2026-10-08 | Aadhaar and development Aadhaar OTP | Snackbar errors, dimmed Verify, 44 dp controls, unlabeled field | **Approved:** same form pattern as mobile entry; consent shows its own message with a red checkbox; the form scrolls to its messages. The interim "ValueX" consent name was replaced by JustQlic on 2026-10-11 following the owner's product-name confirmation |

| 2026-10-08 | Sign Up | Submit dimmed with no reason; messages only for typed-in invalid values; unlabeled fields and switch; faint edges on choices and pickers; 44 dp controls; gender words broken at 200% | **Applied from the approved patterns:** Submit stays enabled and shows a message under every missing or invalid field, scrolling to the first; fields and the terms switch are labelled; `brandControlBorder` edges; 48 dp; gender choices stack at large text; server errors show under the form |
| 2026-10-08 | Terms, Account unavailable, Home, Splash | Plain titles; 44 dp close button; 12 px splash label; fixed-height blocked page | **Applied:** titles and Terms sections are headings; 48 dp close button; 14 px splash label; blocked page scrolls at large text |
| 2026-10-08 | Reduce motion | Animations ignored the system setting | **Applied:** `motionDuration` helper; splash bar static, onboarding jumps, dots and scroll-to-message do not animate |
| 2026-10-08 | Blocking errors (G18) | Errors in a disappearing snackbar | **Approved:** inline `FieldError` everywhere; snackbars only for passing messages |
| 2026-10-08 | Loading (G17) | Spinners were silent and a loading button lost its name | **Applied:** `LoadingIndicator` says "Loading" (en, hi); a button spinner keeps the button label |

| 2026-10-09 | Home page (Figma `2017:635`) | Header gradient ran left to right; page background was a lilac-to-white gradient; promo card used a dark navy gradient; frame was 390 wide | **Owner rule: the design system wins.** Header uses `AppGradients.brand`; page is `brandBackground`; promo card is solid `brandForeground`; layout follows the 428 base and grows with the screen |
| 2026-10-09 | Home text and colours | Poppins used for body text; 9 to 12 px for titles, city, rating, chips and tab labels; price `#2B7FFF` (3.7:1), muted `#64748B` and inactive tab `#94A3B8` (2.6:1) fail contrast; chips in green and magenta tints | **Applied:** DM Sans for body; card text 14 and 16 px; `caption` (12 px) only for badges, chips and tab labels; price `brandLink`; muted `brandMutedText`; chips `brandSurfaceTint` with `brandForeground` text |
| 2026-10-09 | Home controls | Cards, category tiles, See All, dots, Skip-size icons and the camera icon were under 48 dp; fixed card heights; nothing but colour told the current tab | **Applied:** 48 dp tap areas, card edge `brandControlBorder`, equal-height rows that grow with text, current tab also marked by a bar and announced as selected |
| 2026-10-09 | Home bell and cart | Both named "View notifications", counts only as dots | **Owner:** bell on the far right with the cart next to it. Each announces its count ("Cart, 2 items", "Notifications, 3 unread") |
| 2026-10-09 | Home Sell button and promo button | New raised button and a 36 px promo button | **Applied:** raised Sell button inside `BrandBottomNav` (a nav item, not a general button); the promo uses `BrandGradientButton` at 56 dp, so the card is taller than in Figma |
| 2026-10-09 | Sign In (Figma `3:247`, US-106) | Blue `#5B61F6` header with white title, General Sans and Urbanist, uppercase 60 px button, no error states | **Owner rule: the design system wins.** Built on `AuthFormScaffold` like the sign-up steps (back, logo, Poppins title, `MobileNumberField`, `BrandGradientButton`); copy and the "Don't have an account? Sign up" footer taken from Figma. The code step reuses `OtpVerificationView`. Errors are inline `FieldError`s with code-specific text (no account, unfinished registration, suspended, recovery required) |
| 2026-10-11 | Google sign-in steps (US-101): mobile number and code after "Continue with Google" | No Figma frames exist | **Design system applies.** Built exactly like the Sign In steps: `AuthFormScaffold`, `MobileNumberField`, `BrandGradientButton` and the shared `OtpVerificationView` (new `googleLink` channel). The "Continue with Google" button is the existing `OutlinedIconButton` on Create Account; its error shows as a `FieldError` under the button. The development account chooser is a plain `AlertDialog` with the same banner style as the Aadhaar development screen and is removed from release flows by config (`mock` is rejected in prod). Sign In has no Google button because its Figma frame has none. Pending designer review of the two new steps |

| 2026-10-12 | User profile (US-003) | No matching profile or avatar-picker component found in the design library | Use existing Poppins/DM Sans styles, spacing, page background and controls. Profile is a scrollable unframed field list with an edit icon, read-only identity details, inline errors and partial name saves (city removed 2026-10-15: the profile has no location). Reuse `AvatarImage` and `showAvatarPicker`; profile mode filters by server catalog and requires confirmation, while Sign Up keeps its existing immediate-selection behavior. Ratings and public profiles are deferred per backend QA guide |
| 2026-10-12 | Profile page (Figma Make `ProfileScreen.tsx`) | Outfit font; `#EEF0FF` to `#F4F6FF` hero gradient; per-row icon colours (pink, green, amber, orange); `#94A3B8` section labels, `#E2E8FF` footer text and red-400 Sign Out (fail 4.5:1); 12 px caption sizes; uppercase section labels; settings gear as the edit button; rating, transactions, plan badge and Listings/Sold/Reviews stats | **Owner rule: the design system wins.** Poppins heading and DM Sans body; solid `brandSurfaceTint` header (one gradient only); every menu icon is `brandLink` on a `brandMuted` tile; section labels use `label` in `brandMutedText`; footer uses `hint`; Sign Out is a white row with `brandError` icon, text and border; 48 dp edit button with `brandControlBorder` edge and an edit icon (the gear opened Edit Profile); the main navigation is `BrandBottomNav`. Layout, sections, row order and copy follow Make, with ValueX replaced by JustQlic. Rating, transactions, plan and stats are shown with mock values from Make (`profileSummaryProvider`) until the ratings, orders, listings and subscription stories supply real data; the star is `brandAccent` (Make's amber fails contrast) and the stat numbers are `brandForeground`; the 10 px stat labels use `hint` (14 px); the hero fade ends in `brandBackground` like the onboarding fade. Make has no Edit Profile frame, so the existing details screen (read-only identity plus name, city and avatar editing) opens from the edit button at `/profile/details` |
| 2026-10-13 | Profile hub badges (US-103) | Make has no count badges on menu rows; US-103 requires them | **Design system applies.** Count pill on the row: `brandPrimary` fill, white `caption` text (4.51:1), 24 dp high, capped at 99+, announced with the label ("My Orders, 3 new"); no badge when the count is zero or the key is absent. The header shows the joined month in `hint` style (US-103 asks for a joined date; Make has none). The Make menu groups (Buying, Selling, Account) stay; US-103's extra rows (Offers, Account Security, Privacy Settings, My Support Tickets) are not added until their screens exist |
| 2026-10-13 | Sign Out confirmation and progress (US-104) | No Figma frame for the confirmation, progress or offline message | **Design system applies.** Plain Material `AlertDialog` (Cancel and a `brandError` Sign Out text button), a non-dismissible `LoadingIndicator` dialog while the server call runs, and a standard `SnackBar` for the offline message. Hindi strings need native-speaker review. Pending designer review |
| 2026-10-13 | Account Security (US-105): settings page, change mobile or email, active sessions | No Figma frames; Make's Profile has no Account Security row | **Design system applies.** The row is added first in the Profile Account card (lock icon). The page is a profile sub-page like Edit Profile (AppBar back, `brandBackground`): cards in the Profile menu style with an icon tile, a label and value, and a 48 dp text button (`Change`, `Verify now`). Aadhaar status is an icon plus words; the current device carries a "This device" tag. "Log out of all other devices" is a `SingleToneButton` after a confirmation dialog; Delete My Account reuses the destructive row of Sign Out. The change pages reuse `MobileNumberField`, `OtpInput`, `FieldError` and `BrandGradientButton`; the resend line is now the shared `OtpResendRow`. At large text the row buttons move below the text so labels never truncate. Pending designer review |
| 2026-10-13 | Notifications (US-077, Figma Make `NotificationsScreen.tsx`) | Tailwind pastel icon tiles (blue, purple, green, yellow, orange); `#94A3B8` time and `#64748B` text (fail 4.5:1); 12 px time; unread told by colour and a 4 px left border; All/Orders/Messages/Listings tabs always shown; "Mark all read" | **Owner: brand tokens only; Make is the visual reference.** Tile `brandMuted` with a `brandLink` icon (the Profile row tile); the three account-state alerts (under review, suspended, banned) use a `brandError` tint and icon. Time is 14 px `hint`, text `bodySecondary`. Unread adds a dot and an "Unread" announcement to the left bar. **Owner:** tabs All, Account, Orders, Messages, Listings, Others, each hidden when it has no notification (the row is also hidden with a single category); Mark all read calls a new backend endpoint |

| 2026-10-14 | Address search and verification (US-108, Sign Up and Home location sheet) | No Figma design | Built from existing tokens only (no new colour, font or radius): the search field and suggestion list use the text-field and card styles, rows are 48 dp, and verification is shown as icon plus words (checking, verified, refused, cannot check). Defaults chosen by the developer; **screenshots still to be reviewed by the product owner** |
| 2026-10-15 | Sign Up form and Home location sheet (address design change) | Sign Up asked for date of birth, state, city, address and pincode, and the Home sheet had a typed-address stand-in | Sign Up now has avatar, name, optional gender (tap again to clear), read-only email and phone and the terms switch; `DateOfBirthField` is removed and `StatePickerField` and the address search stay in the shared address component for checkout and listing. The Home sheet has only "Use my current location" and "Use my saved location"; the latter opens a pop-up of saved addresses (name and full address) from `GET /users/me/addresses`. Built from existing tokens only; **screenshots still to be reviewed by the product owner** |

| 2026-10-17 | Sell Item Details (US-114, Figma Make `CreateListingScreen` details and price steps) | Make uses raw Tailwind styling, a free-text location, an AI price card and 5 progress steps | **Design system applies; page look follows Make (read through the Figma MCP, content unchanged).** Small upper-case labels above fields; filled inputs; pill `OptionChip`s at the Make size (about 30 px tall, 14 px text, 12 px side padding) inside a 48 dp tap area, as for the back button (category blue, condition green with the new `brandSuccessText` and `brandSuccessTint` for 4.5:1; selected state also shown by a check and a 2 px edge); Location as a filled field with a pin; price typed at 24 px bold with a `brandLink` rupee sign; blue AI banner and an amber price note (`sellNoteTint`, `sellNoteBorder`); `BrandGradientButton` with a trailing chevron. Categories take at most 3 rows; the rest are behind a last **Others** chip that opens a pop-up (a chosen hidden category moves onto the page). Location stays read-only from Home. No AI price card. **Screenshots still to be reviewed by the product owner**; Hindi needs review |
| 2026-10-17 | Choose Listing Plan (US-078, Figma Make `ListingPlanScreen.tsx`) | Make shows hard-coded plans with per-plan colours (`#8892B0` fails contrast as text), glow shadows, "Pay ₹X — Continue" and "Secure payment" text | **Design system applies; look follows Make.** `SellStepHeader` (step 3 of 4); `PlanCard` radio cards with an icon tile, name, badge pill, price with the original struck through, check lines and a Selected mark; selected card has a 2 px accent edge and a soft gradient. Accent and icon follow the card position (grey-blue star, magenta bolt, blue crown), never the plan code; prices are `brandForeground` (not the accent) for contrast. `PlanBreakdown` card (original, discount in `brandSuccessText`, GST, total, "Inclusive of GST") is new and is not in Make. The button is **Review Listing** with a chevron; Make's payment wording and "Secure payment" line are left out until US-008. Plans, prices and lines come from the server. **Screenshots still to be reviewed by the product owner**; Hindi needs review |
| 2026-10-18 | Choose Listing Plan card look (US-078 follow-up, product owner chose it after trying three looks) | Make fills the selected card with a plan-coloured gradient and shows a ripple on tap; grey `#8892B0` fails contrast as text | **All card and breakdown text is `brandForeground`.** The selected card has no fill: it is marked by a 2 px accent edge, a soft glow in the plan colour (`sellPlanGlowBasic`, `sellPlanGlowBoosted`, `sellPlanGlowPriority`, from Make), a solid icon tile, the checks and the Selected row. The validity sits under the plan name. No ripple or highlight on tap. Unselected cards have a faint `brandBorder` edge and a soft shadow (approved exception below). **Review Listing** stays the brand gradient button. |
| 2026-10-19 | Add Photos and Item Details makeover (follows the plan card look) | Both pages used flat tinted blocks and dark photo strips; the Add Photos subtitle said "min 1" while the app needs 2 photos; the photo count was shown twice | **Reuses the plan card look.** New `SoftCard` (white, faint `brandBorder` edge, soft shadow) and `IconTile` (soft blue square, or brand gradient with a white icon) in `core/widgets/soft_card.dart`. Add Photos: the "Let AI do the work" card keeps its pastel gradient, with a 48 px gradient icon tile and a soft shadow; the empty state, tips and Add tile are soft cards; a **Your photos** row shows the count pill (`1/10`) in place of the count under the page title, which now always reads "(min 2, max 10)"; **MAIN** is a solid `brandPrimary` pill. Item Details: three soft cards (title and category; condition and description; location, price and note), section labels with an icon tile, and a sparkle plus **AI generated** mark under each AI-filled field that disappears once the seller edits it (none in manual mode, none for price). All new text is `brandForeground`. Buttons stay `BrandGradientButton`. **Screenshots still to be reviewed by the product owner**; Hindi needs review |

### Approved exceptions

Add a row here only when the product owner approves decision B in section 6.1.

| Date | Screen | Element | Figma value kept | Approved by |
|---|---|---|---|---|
| 2026-10-18 | Choose Listing Plan | Edge of an unselected plan card: faint `brandBorder` (12% blue, about 1.2:1) with a soft shadow, not `brandControlBorder` (3:1) | Make's faint card edge | Product owner. The card is large, and selection is also shown by the Selected row, the checks and the solid icon tile |
| 2026-10-19 | Add Photos, Item Details | Faint `brandBorder` edge with the same soft shadow on `SoftCard` and the Add tile | Same exception, now "wherever appropriate" for large white cards | Product owner. Each card has a visible heading, and no control relies on the edge alone (fields keep their `brandControlBorder`) |

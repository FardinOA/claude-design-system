# Icon Usage — imported reference

> **Status: advisory, not authoritative.** This is imported craft knowledge,
> tier 5 in CLAUDE.md §7's Knowledge Layer Priority. It records what is
> generally known about a *problem*, never what a given product should look
> like. It is consulted during implementation and review — never during
> `63-design-territories`, and it never overrides case-study evidence
> (`patterns/`), `design-dna.md`, or an anti-slop finding. If this file and
> the product's art direction disagree, the art direction wins and the
> disagreement is worth recording.
>
> **Source:** [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
> v2.13.0 (MIT) — see `references/knowledge/ATTRIBUTION.md`.

105 icons across 18 categories, keyed on **semantic role** rather than on visual style. The valuable columns are `Semantic Role` and `Allowed Contexts`, which encode the decorative / meaningful / interactive distinction that decides an icon's accessibility treatment. The specific Phosphor glyph names are the disposable part — swap the library freely; the role taxonomy transfers.

## The distinction that matters

| Role | Meaning | Required treatment |
|---|---|---|
| `decorative` | Sits beside visible text that already carries the meaning | `aria-hidden="true"` |
| `meaningful` | Carries meaning no adjacent text conveys | Needs a text alternative |
| `interactive` | Inside a control (button, toggle, disclosure) | The *control* needs an accessible name, plus any applicable state (`aria-pressed`, `aria-expanded`) |

The same glyph changes role by context — a magnifier beside the word "Search" is decorative; alone in a button it is interactive. Role is a property of the usage, not of the icon, which is why `Allowed Contexts` lists more than one value for most entries. `07-iconography` owns style, weight, and grid decisions; this file only answers the accessibility question.

## Index

- [Navigation](#navigation) — 8
- [Action](#action) — 12
- [Status](#status) — 8
- [Communication](#communication) — 5
- [User](#user) — 5
- [Media](#media) — 7
- [Commerce](#commerce) — 7
- [Data](#data) — 6
- [Files](#files) — 7
- [Layout](#layout) — 6
- [Social](#social) — 6
- [Device](#device) — 5
- [Security](#security) — 6
- [Location](#location) — 4
- [Time](#time) — 4
- [Development](#development) — 4
- [Style Config](#style-config) — 4
- [Guideline](#guideline) — 1

---

## Navigation

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `list` | interactive | decorative / meaningful / interactive | Mobile navigation drawer toggle sidebar |
| `arrow-left` | interactive | decorative / meaningful / interactive | Back button breadcrumb navigation |
| `arrow-right` | interactive | decorative / meaningful / interactive | Forward button next step CTA |
| `caret-down` | interactive | decorative / meaningful / interactive | Dropdown toggle accordion header |
| `caret-up` | interactive | decorative / meaningful / interactive | Accordion collapse minimize |
| `house` | meaningful | decorative / meaningful / interactive | Home navigation main page |
| `x` | interactive | decorative / meaningful / interactive | Modal close dismiss button |
| `arrow-square-out` | interactive | decorative / meaningful / interactive | External link indicator |

**`list`** — <List size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { List } from '@phosphor-icons/react'
```

**`arrow-left`** — <ArrowLeft size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowLeft } from '@phosphor-icons/react'
```

**`arrow-right`** — <ArrowRight size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowRight } from '@phosphor-icons/react'
```

**`caret-down`** — <CaretDown size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { CaretDown } from '@phosphor-icons/react'
```

**`caret-up`** — <CaretUp size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { CaretUp } from '@phosphor-icons/react'
```

**`house`** — <House size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { House } from '@phosphor-icons/react'
```

**`x`** — <X size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { X } from '@phosphor-icons/react'
```

**`arrow-square-out`** — <ArrowSquareOut size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowSquareOut } from '@phosphor-icons/react'
```

---

## Action

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `plus` | interactive | decorative / meaningful / interactive | Add button create new item |
| `minus` | interactive | decorative / meaningful / interactive | Remove item quantity decrease |
| `trash` | interactive | decorative / meaningful / interactive | Delete action destructive |
| `pencil-simple` | interactive | decorative / meaningful / interactive | Edit button modify content |
| `floppy-disk` | interactive | decorative / meaningful / interactive | Save button persist changes |
| `download-simple` | meaningful | decorative / meaningful / interactive | Download file export |
| `upload-simple` | meaningful | decorative / meaningful / interactive | Upload file import |
| `copy` | meaningful | decorative / meaningful / interactive | Copy to clipboard |
| `share` | interactive | decorative / meaningful / interactive | Share button social |
| `magnifying-glass` | interactive | decorative / meaningful / interactive | Search input bar |
| `funnel` | interactive | decorative / meaningful / interactive | Filter dropdown sort |
| `gear` | meaningful | decorative / meaningful / interactive | Settings page configuration |

**`plus`** — <Plus size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Plus } from '@phosphor-icons/react'
```

**`minus`** — <Minus size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Minus } from '@phosphor-icons/react'
```

**`trash`** — <Trash size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Trash } from '@phosphor-icons/react'
```

**`pencil-simple`** — <PencilSimple size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { PencilSimple } from '@phosphor-icons/react'
```

**`floppy-disk`** — <FloppyDisk size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { FloppyDisk } from '@phosphor-icons/react'
```

**`download-simple`** — <DownloadSimple size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { DownloadSimple } from '@phosphor-icons/react'
```

**`upload-simple`** — <UploadSimple size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { UploadSimple } from '@phosphor-icons/react'
```

**`copy`** — <Copy size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Copy } from '@phosphor-icons/react'
```

**`share`** — <Share size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Share } from '@phosphor-icons/react'
```

**`magnifying-glass`** — <MagnifyingGlass size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { MagnifyingGlass } from '@phosphor-icons/react'
```

**`funnel`** — <Funnel size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Funnel } from '@phosphor-icons/react'
```

**`gear`** — <Gear size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Gear } from '@phosphor-icons/react'
```

---

## Status

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `check` | meaningful | decorative / meaningful / interactive | Success state checkmark |
| `check-circle` | meaningful | decorative / meaningful / interactive | Success badge verified |
| `x-circle` | meaningful | decorative / meaningful / interactive | Error state failed |
| `warning` | meaningful | decorative / meaningful / interactive | Warning message caution |
| `warning-circle` | meaningful | decorative / meaningful / interactive | Info notice alert |
| `info` | meaningful | decorative / meaningful / interactive | Information tooltip help |
| `circle-notch` | meaningful | decorative / meaningful / interactive | Loading state spinner |
| `clock` | meaningful | decorative / meaningful / interactive | Pending time schedule |

**`check`** — <Check size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Check } from '@phosphor-icons/react'
```

**`check-circle`** — <CheckCircle size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { CheckCircle } from '@phosphor-icons/react'
```

**`x-circle`** — <XCircle size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { XCircle } from '@phosphor-icons/react'
```

**`warning`** — <Warning size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Warning } from '@phosphor-icons/react'
```

**`warning-circle`** — <WarningCircle size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { WarningCircle } from '@phosphor-icons/react'
```

**`info`** — <Info size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Info } from '@phosphor-icons/react'
```

**`circle-notch`** — <CircleNotch size={20} weight="regular" className="animate-spin" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { CircleNotch } from '@phosphor-icons/react'
```

**`clock`** — <Clock size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Clock } from '@phosphor-icons/react'
```

---

## Communication

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `envelope` | meaningful | decorative / meaningful / interactive | Email contact inbox |
| `chat-circle` | meaningful | decorative / meaningful / interactive | Chat comment message |
| `phone` | meaningful | decorative / meaningful / interactive | Phone contact call |
| `paper-plane-tilt` | meaningful | decorative / meaningful / interactive | Send message submit |
| `bell` | meaningful | decorative / meaningful / interactive | Notification bell alert |

**`envelope`** — <Envelope size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Envelope } from '@phosphor-icons/react'
```

**`chat-circle`** — <ChatCircle size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ChatCircle } from '@phosphor-icons/react'
```

**`phone`** — <Phone size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Phone } from '@phosphor-icons/react'
```

**`paper-plane-tilt`** — <PaperPlaneTilt size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { PaperPlaneTilt } from '@phosphor-icons/react'
```

**`bell`** — <Bell size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Bell } from '@phosphor-icons/react'
```

---

## User

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `user` | meaningful | decorative / meaningful / interactive | User profile account |
| `users` | meaningful | decorative / meaningful / interactive | Team group members |
| `user-plus` | interactive | decorative / meaningful / interactive | Add user invite |
| `sign-in` | meaningful | decorative / meaningful / interactive | Login signin |
| `sign-out` | meaningful | decorative / meaningful / interactive | Logout signout |

**`user`** — <User size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { User } from '@phosphor-icons/react'
```

**`users`** — <Users size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Users } from '@phosphor-icons/react'
```

**`user-plus`** — <UserPlus size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { UserPlus } from '@phosphor-icons/react'
```

**`sign-in`** — <SignIn size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { SignIn } from '@phosphor-icons/react'
```

**`sign-out`** — <SignOut size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { SignOut } from '@phosphor-icons/react'
```

---

## Media

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `image` | meaningful | decorative / meaningful / interactive | Image photo gallery |
| `video` | interactive | decorative / meaningful / interactive | Video player media |
| `play` | interactive | decorative / meaningful / interactive | Play button video audio |
| `pause` | interactive | decorative / meaningful / interactive | Pause button media |
| `speaker-high` | meaningful | decorative / meaningful / interactive | Volume audio sound |
| `microphone` | meaningful | decorative / meaningful / interactive | Microphone voice record |
| `camera` | meaningful | decorative / meaningful / interactive | Camera photo capture |

**`image`** — <Image size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Image } from '@phosphor-icons/react'
```

**`video`** — <Video size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Video } from '@phosphor-icons/react'
```

**`play`** — <Play size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Play } from '@phosphor-icons/react'
```

**`pause`** — <Pause size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Pause } from '@phosphor-icons/react'
```

**`speaker-high`** — <SpeakerHigh size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { SpeakerHigh } from '@phosphor-icons/react'
```

**`microphone`** — <Microphone size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Microphone } from '@phosphor-icons/react'
```

**`camera`** — <Camera size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Camera } from '@phosphor-icons/react'
```

---

## Commerce

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `shopping-cart` | meaningful | decorative / meaningful / interactive | Shopping cart e-commerce |
| `shopping-bag` | meaningful | decorative / meaningful / interactive | Shopping bag purchase |
| `credit-card` | interactive | decorative / meaningful / interactive | Payment credit card |
| `currency-dollar` | meaningful | decorative / meaningful / interactive | Price money currency |
| `tag` | meaningful | decorative / meaningful / interactive | Price tag label |
| `gift` | meaningful | decorative / meaningful / interactive | Gift reward offer |
| `percent` | meaningful | decorative / meaningful / interactive | Discount percentage sale |

**`shopping-cart`** — <ShoppingCart size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ShoppingCart } from '@phosphor-icons/react'
```

**`shopping-bag`** — <ShoppingBag size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ShoppingBag } from '@phosphor-icons/react'
```

**`credit-card`** — <CreditCard size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { CreditCard } from '@phosphor-icons/react'
```

**`currency-dollar`** — <CurrencyDollar size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { CurrencyDollar } from '@phosphor-icons/react'
```

**`tag`** — <Tag size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Tag } from '@phosphor-icons/react'
```

**`gift`** — <Gift size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Gift } from '@phosphor-icons/react'
```

**`percent`** — <Percent size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Percent } from '@phosphor-icons/react'
```

---

## Data

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `chart-bar` | meaningful | decorative / meaningful / interactive | Bar chart analytics |
| `chart-pie` | meaningful | decorative / meaningful / interactive | Pie chart distribution |
| `trend-up` | meaningful | decorative / meaningful / interactive | Growth trend positive |
| `trend-down` | meaningful | decorative / meaningful / interactive | Decline trend negative |
| `pulse` | meaningful | decorative / meaningful / interactive | Activity monitor pulse |
| `database` | meaningful | decorative / meaningful / interactive | Database storage |

**`chart-bar`** — <ChartBar size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ChartBar } from '@phosphor-icons/react'
```

**`chart-pie`** — <ChartPie size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ChartPie } from '@phosphor-icons/react'
```

**`trend-up`** — <TrendUp size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { TrendUp } from '@phosphor-icons/react'
```

**`trend-down`** — <TrendDown size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { TrendDown } from '@phosphor-icons/react'
```

**`pulse`** — <Pulse size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Pulse } from '@phosphor-icons/react'
```

**`database`** — <Database size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Database } from '@phosphor-icons/react'
```

---

## Files

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `file` | meaningful | decorative / meaningful / interactive | File document |
| `file-text` | meaningful | decorative / meaningful / interactive | Text document article |
| `folder` | meaningful | decorative / meaningful / interactive | Folder directory |
| `folder-open` | meaningful | decorative / meaningful / interactive | Open folder browse |
| `paperclip` | meaningful | decorative / meaningful / interactive | Attachment paperclip |
| `link` | meaningful | decorative / meaningful / interactive | Link URL hyperlink |
| `clipboard` | meaningful | decorative / meaningful / interactive | Clipboard paste |

**`file`** — <File size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { File } from '@phosphor-icons/react'
```

**`file-text`** — <FileText size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { FileText } from '@phosphor-icons/react'
```

**`folder`** — <Folder size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Folder } from '@phosphor-icons/react'
```

**`folder-open`** — <FolderOpen size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { FolderOpen } from '@phosphor-icons/react'
```

**`paperclip`** — <Paperclip size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Paperclip } from '@phosphor-icons/react'
```

**`link`** — <Link size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Link } from '@phosphor-icons/react'
```

**`clipboard`** — <Clipboard size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Clipboard } from '@phosphor-icons/react'
```

---

## Layout

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `grid-four` | meaningful | decorative / meaningful / interactive | Grid layout gallery |
| `list-bullets` | meaningful | decorative / meaningful / interactive | List view rows |
| `columns` | meaningful | decorative / meaningful / interactive | Column layout split |
| `arrows-out` | meaningful | decorative / meaningful / interactive | Fullscreen maximize |
| `arrows-in` | meaningful | decorative / meaningful / interactive | Minimize reduce |
| `sidebar` | meaningful | decorative / meaningful / interactive | Sidebar panel |

**`grid-four`** — <GridFour size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { GridFour } from '@phosphor-icons/react'
```

**`list-bullets`** — <ListBullets size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ListBullets } from '@phosphor-icons/react'
```

**`columns`** — <Columns size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Columns } from '@phosphor-icons/react'
```

**`arrows-out`** — <ArrowsOut size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowsOut } from '@phosphor-icons/react'
```

**`arrows-in`** — <ArrowsIn size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowsIn } from '@phosphor-icons/react'
```

**`sidebar`** — <Sidebar size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Sidebar } from '@phosphor-icons/react'
```

---

## Social

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `heart` | meaningful | decorative / meaningful / interactive | Like favorite love |
| `star` | meaningful | decorative / meaningful / interactive | Star rating favorite |
| `thumbs-up` | meaningful | decorative / meaningful / interactive | Like approve thumb |
| `thumbs-down` | meaningful | decorative / meaningful / interactive | Dislike disapprove |
| `bookmark` | meaningful | decorative / meaningful / interactive | Bookmark save |
| `flag` | meaningful | decorative / meaningful / interactive | Flag report |

**`heart`** — <Heart size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Heart } from '@phosphor-icons/react'
```

**`star`** — <Star size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Star } from '@phosphor-icons/react'
```

**`thumbs-up`** — <ThumbsUp size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ThumbsUp } from '@phosphor-icons/react'
```

**`thumbs-down`** — <ThumbsDown size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ThumbsDown } from '@phosphor-icons/react'
```

**`bookmark`** — <Bookmark size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Bookmark } from '@phosphor-icons/react'
```

**`flag`** — <Flag size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Flag } from '@phosphor-icons/react'
```

---

## Device

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `device-mobile` | meaningful | decorative / meaningful / interactive | Mobile smartphone |
| `device-tablet` | meaningful | decorative / meaningful / interactive | Tablet device |
| `monitor` | meaningful | decorative / meaningful / interactive | Desktop monitor |
| `laptop` | meaningful | decorative / meaningful / interactive | Laptop computer |
| `printer` | meaningful | decorative / meaningful / interactive | Printer print |

**`device-mobile`** — <DeviceMobile size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { DeviceMobile } from '@phosphor-icons/react'
```

**`device-tablet`** — <DeviceTablet size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { DeviceTablet } from '@phosphor-icons/react'
```

**`monitor`** — <Monitor size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Monitor } from '@phosphor-icons/react'
```

**`laptop`** — <Laptop size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Laptop } from '@phosphor-icons/react'
```

**`printer`** — <Printer size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Printer } from '@phosphor-icons/react'
```

---

## Security

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `lock` | meaningful | decorative / meaningful / interactive | Lock secure |
| `lock-open` | meaningful | decorative / meaningful / interactive | Unlock open |
| `shield` | meaningful | decorative / meaningful / interactive | Shield protection |
| `key` | meaningful | decorative / meaningful / interactive | Key password |
| `eye` | meaningful | decorative / meaningful / interactive | Show password view |
| `eye-slash` | meaningful | decorative / meaningful / interactive | Hide password |

**`lock`** — <Lock size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Lock } from '@phosphor-icons/react'
```

**`lock-open`** — <LockOpen size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { LockOpen } from '@phosphor-icons/react'
```

**`shield`** — <Shield size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Shield } from '@phosphor-icons/react'
```

**`key`** — <Key size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Key } from '@phosphor-icons/react'
```

**`eye`** — <Eye size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Eye } from '@phosphor-icons/react'
```

**`eye-slash`** — <EyeSlash size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { EyeSlash } from '@phosphor-icons/react'
```

---

## Location

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `map-pin` | meaningful | decorative / meaningful / interactive | Location pin marker |
| `map-trifold` | meaningful | decorative / meaningful / interactive | Map directions |
| `compass` | meaningful | decorative / meaningful / interactive | Navigation compass |
| `globe` | meaningful | decorative / meaningful / interactive | Globe world |

**`map-pin`** — <MapPin size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { MapPin } from '@phosphor-icons/react'
```

**`map-trifold`** — <MapTrifold size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { MapTrifold } from '@phosphor-icons/react'
```

**`compass`** — <Compass size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Compass } from '@phosphor-icons/react'
```

**`globe`** — <Globe size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Globe } from '@phosphor-icons/react'
```

---

## Time

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `calendar` | meaningful | decorative / meaningful / interactive | Calendar date |
| `arrows-clockwise` | meaningful | decorative / meaningful / interactive | Refresh reload |
| `arrow-counter-clockwise` | meaningful | decorative / meaningful / interactive | Undo revert |
| `arrow-clockwise` | meaningful | decorative / meaningful / interactive | Redo forward |

**`calendar`** — <Calendar size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Calendar } from '@phosphor-icons/react'
```

**`arrows-clockwise`** — <ArrowsClockwise size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowsClockwise } from '@phosphor-icons/react'
```

**`arrow-counter-clockwise`** — <ArrowCounterClockwise size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowCounterClockwise } from '@phosphor-icons/react'
```

**`arrow-clockwise`** — <ArrowClockwise size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowClockwise } from '@phosphor-icons/react'
```

---

## Development

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `code` | meaningful | decorative / meaningful / interactive | Code development |
| `terminal` | meaningful | decorative / meaningful / interactive | Terminal console |
| `git-branch` | meaningful | decorative / meaningful / interactive | Git branch |
| `github-logo` | meaningful | decorative / meaningful / interactive | GitHub repository |

**`code`** — <Code size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Code } from '@phosphor-icons/react'
```

**`terminal`** — <Terminal size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Terminal } from '@phosphor-icons/react'
```

**`git-branch`** — <GitBranch size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { GitBranch } from '@phosphor-icons/react'
```

**`github-logo`** — <GithubLogo size={20} weight="regular" />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { GithubLogo } from '@phosphor-icons/react'
```

---

## Style Config

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `bold-typography-icon-system` | meaningful | decorative / meaningful / interactive | Bold Typography Mobile style: weight="regular". Size 20px for UI controls, 32px for feature anchors. Icons MUST be paired with a Mono-stack text label (JetBrains Mono). Standalone icons only allowed for standard navigation (e.g., Back arrow). Accent color #FF3D00 only. |
| `cyberpunk-icon-system` | meaningful | decorative / meaningful / interactive | Cyberpunk Mobile HUD style: weight="regular", color={colors.accent} (#00FF88 Matrix Green). Wrap every icon in a View with shadowColor: colors.accent / shadowOpacity: 0.6 / shadowRadius: 8 to simulate neon glow. Use borderRadius: 0 on wrapper. Avoid rounded icon containers. Always pair icon with data label in JetBrains Mono. |
| `academia-icon-system` | meaningful | decorative / meaningful / interactive | Academia (Scholarly Mobile) style: weight="thin" (thin engraved feel), color={colors.brass} (#C9A962). No sharp geometric or tech-inspired icons. Prefer book, scroll, key, quill-type icon metaphors. Wrap in circular View with 1px brass border. Avoid neon or saturated colored icons. All icon-only navigation must have an accessibilityLabel. |
| `web3-bitcoin-icon-system` | meaningful | decorative / meaningful / interactive | Bitcoin DeFi Mobile style: weight="regular", color={colors.bitcoinOrange} (#F7931A). Wrap icons in circular BlurView (intensity: 20) with 1px borderColor: '#F7931A' border (Holographic Node effect). shadowColor: '#F7931A' / shadowOpacity: 0.4 / shadowRadius: 8. Prefer finance/data icons (TrendUp, Wallet, Shield, Layers). All data icons use JetBrains Mono label. |

**`bold-typography-icon-system`** — <ArrowRight size={20} weight="regular" color={colors.accent} />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { ArrowRight } from 'phosphor-react-native'
```

**`cyberpunk-icon-system`** — <Lightning size={24} weight="regular" color={colors.accent} />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Lightning } from 'phosphor-react-native'
```

**`academia-icon-system`** — <BookOpen size={22} weight="thin" color={colors.brass} />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { BookOpen } from 'phosphor-react-native'
```

**`web3-bitcoin-icon-system`** — <TrendUp size={24} weight="regular" color={colors.bitcoinOrange} />; Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { TrendUp } from 'phosphor-react-native'
```

---

## Guideline

| Icon | Role | Allowed contexts | Best for |
|---|---|---|---|
| `icon-context-accessibility` | guideline | decorative / meaningful / interactive | Contextual icon semantics, icon accessibility, and library fallback rules |

**`icon-context-accessibility`** — Prefer the most semantically precise Phosphor icon, even if it is outside this curated subset. Use Heroicons only as a consistent fallback. Keep one visual family per surface. Context is chosen by use: if decorative beside visible text, set aria-hidden="true"; if meaningful without equivalent visible text, provide a text alternative; if inside an interactive control, give the control an accessible name and expose applicable state (for example aria-pressed or aria-expanded).

```tsx
import { Question } from '@phosphor-icons/react'; import { QuestionMarkCircleIcon } from '@heroicons/react/24/outline';
```

---

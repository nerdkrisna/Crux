<div align="center">

# 🧠 Crux — Intelligent Personal & Productivity Workspace

**A responsive, multi-module life-organization and productivity web platform crafted for Gen Z & Millennials.**

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript_ES6-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Font Awesome](https://img.shields.io/badge/Font_Awesome_6.4-528DD7?style=for-the-badge&logo=fontawesome&logoColor=white)
![Zero Build](https://img.shields.io/badge/Build_Step-None_(Zero_Config)-8B5CF6?style=for-the-badge)
![Responsive](https://img.shields.io/badge/Responsive-Mobile_%7C_Tablet_%7C_Desktop-10B981?style=for-the-badge)

*Multi-page UI architecture · 9,683 lines of hand-crafted code · Interactive DOM animations · Slide-out navigation system*

[Quick Start](#-quick-start-one-click-launch) · [Architecture](#-system-architecture) · [Modules](#-platform-modules) · [Design System](#-uiux--design-system) · [Engineering Audit](#-engineering-audit--roadmap)

</div>

---

## 📌 Executive Summary

**Crux** (`DE-Sem-5-main`) is a multi-page frontend web application conceived as a unified digital hub where students and young professionals can organize **five core pillars of life**—Academics & Career, Personal Productivity, Mental Wellness, Financial Growth, and Creative Hobbies—inside a single cohesive dark-mode interface.

Instead of relying on heavy frontend frameworks or build pipelines, Crux demonstrates mastery of **core web platform fundamentals**: semantic HTML5, modular CSS3 (animations, Flexbox/Grid, multi-breakpoint responsiveness), and vanilla ES6 JavaScript (`IntersectionObserver`, dynamic DOM effects, ripple interactions, animated counters, and smooth navigation state tracking).

> **Interview Positioning:** This repository represents the **UI/UX prototype & frontend foundation** phase of the Crux platform—engineered with zero runtime dependencies so it loads instantaneously and can be seamlessly backed by REST/GraphQL APIs, authentication, and AI services in subsequent phases.

---

## ✨ Key Metrics at a Glance

| Metric | Value | Source |
| :--- | :--- | :--- |
| **Total Source Lines** | `9,683` LOC | 6 HTML · 6 CSS · 5 JS files |
| **HTML Markup** | `2,270` lines | `index`, `academic`, `personal`, `mental`, `financial`, `creative` |
| **CSS Styling** | `6,504` lines | Dedicated stylesheet per module + 18 `@media` rules |
| **JavaScript Logic** | `909` lines | Vanilla ES6 DOM & animation controllers |
| **Visual Assets** | `4` PNG cards (`~3.42 MB` total) | `imagescard1.png` – `imagescard4.png` |
| **External Libraries** | `2` CDNs | Google Fonts (`Inter`) & Font Awesome `6.4.0` |
| **Backend / Database** | None (Client-Side Prototype) | Zero server cost · Instant static deployment |

---

## 🏗 System Architecture

### Multi-Page Navigation & Runtime Architecture

```mermaid
flowchart TB
    User(["👤 End User / Browser"])

    subgraph Hub["🏠 Core Entry Point"]
        IDX["index.html<br/>(Hub · Hero · Services · Reviews)"]
        IDX_CSS["styles.css"]
        IDX_JS["script.js"]
        IDX --- IDX_CSS
        IDX --- IDX_JS
    end

    subgraph Modules["📦 Specialized Life-Pillar Modules"]
        direction LR
        ACAD["🎓 academic.html<br/>academic.css + academic.js"]
        PERS["⏱ personal.html<br/>personal.css"]
        MENT["💚 mental.html<br/>mental.css + mental.js"]
        FIN["💰 financial.html<br/>financial.css + financial.js"]
        CREA["🎨 creative.html<br/>creative.css + creative.js"]
    end

    subgraph Assets["🖼 Local Assets & External CDNs"]
        IMG["imagescard1.png – imagescard4.png"]
        GFONT["Google Fonts: Inter (300–700)"]
        FA["Font Awesome 6.4.0 CSS"]
    end

    User --> IDX
    IDX <-->|"Slide-Out Sidebar<br/>& CTA Deep-Links"| ACAD
    IDX <-->|"Slide-Out Sidebar<br/>& CTA Deep-Links"| PERS
    IDX <-->|"Slide-Out Sidebar<br/>& CTA Deep-Links"| MENT
    IDX <-->|"Slide-Out Sidebar<br/>& CTA Deep-Links"| FIN
    IDX <-->|"Slide-Out Sidebar<br/>& CTA Deep-Links"| CREA

    IDX --> IMG
    Hub -.-> GFONT
    Hub -.-> FA
    Modules -.-> GFONT
    Modules -.-> FA

    style Hub fill:#1e1b4b,stroke:#8B5CF6,color:#fff
    style Modules fill:#0f172a,stroke:#667eea,color:#fff
    style Assets fill:#18181b,stroke:#52525b,color:#e4e4e7
```

### User Interaction & DOM Event Flow

```mermaid
sequenceDiagram
    actor User
    participant Browser as Browser DOM
    participant JS as Module Controller (.js)
    participant IO as IntersectionObserver

    User->>Browser: Opens index.html (or module page)
    Browser->>JS: Load script & register listeners
    JS->>IO: Observe .section / .skill-tag / .hero-stats
    JS->>Browser: Log load performance (performance.now())

    User->>Browser: Clicks Menu Toggle
    Browser->>JS: click event on .menu-toggle
    JS->>Browser: Toggle .sidebar.active (slide-in drawer)

    User->>Browser: Scrolls down page
    Browser->>IO: Section enters viewport (threshold: 0.1)
    IO->>Browser: Animate opacity: 1, translateY(0)
    Browser->>JS: Scroll spy updates active nav link & section indicator

    User->>Browser: Clicks CTA / Button / Mood Option
    JS->>Browser: Inject dynamic ripple element (600ms lifecycle)
    JS->>Browser: Update active UI state (e.g., .mood-option.active)
```

---

## 🧩 Platform Modules

| Page | Module Purpose | Core UI Sections & Highlights | Styling & Script |
| :--- | :--- | :--- | :--- |
| **[`index.html`](index.html)** | **Unified Hub & Landing** | Hero (`"Achieve More with Less"`), infinite scrolling marquee (`STAY ORGANIZED`), 3 visual showcase cards, Vision & Overview, Services pricing (`₹50` / `₹100` / `₹80`), 5 pillar preview cards, Reviews/Testimonials, Footer | `styles.css` (1,384 L)<br/>`script.js` (287 L) |
| **[`academic.html`](academic.html)** | **Academic & Career Growth** | Animated stats (`500+` paths, `10K+` students, `95%` rate), Smart Learning Paths / Career Planning / Skill Tracking, curated tracks (*Software Development*, *Data Science*, *UI/UX Design*), Success Stories | `academic.css` (977 L)<br/>`academic.js` (305 L) |
| **[`personal.html`](personal.html)** | **Personal Growth & Productivity** | Productivity stats (`25%` boost, `50K+` goals, `98%` satisfaction), Smart Scheduler / Task Master / Focus Mode cards, Habit Tracker with visual completion bars (*Exercise 85%*, *Reading 92%*, *Sleep 78%*), Success Stories | `personal.css` (1,160 L)<br/>*(`personal.js` planned)* |
| **[`mental.html`](mental.html)** | **Mental Health & Emotional Support** | Wellness ring visual, Interactive Mood Tracker (`Happy`, `Calm`, `Anxious`, `Sad`), Meditation Hub (`5-Min Breathing`, `10-Min Meditation`, `Sleep Stories`), Support Chat modes, Self-Care Dashboard metrics, **24/7 Crisis Support** (`988`, `741741`) | `mental.css` (1,324 L)<br/>`mental.js` (135 L) |
| **[`financial.html`](financial.html)** | **Financial Growth** | Animated bar chart visual, Wealth stats (`$50K+` avg savings, `15%` ROI improvement, `5K+` users), Budget Planning / Investment Insights / Financial Education cards | `financial.css` (827 L)<br/>`financial.js` (91 L) |
| **[`creative.html`](creative.html)** | **Creative, Hobbies & Coding** | Interactive color palette visual, Creative stats (`100+` projects, `50+` categories, `25K+` ideas), Creative Writing / Coding Projects / Hobby Discovery tools | `creative.css` (832 L)<br/>`creative.js` (91 L) |

---

## 🎨 UI/UX & Design System

Crux uses a cohesive **high-contrast dark canvas paired with vibrant violet accents** and crisp glass-like micro-interactions.

| Token | Value | Usage |
| :--- | :--- | :--- |
| **Primary Background** | `#000000` | Global canvas & fixed top header |
| **Primary Accent** | `#8B5CF6` | Header bottom border, sidebar border, section indicator pill |
| **Secondary Gradient** | `#667eea` → `#764ba2` | Hero highlights, buttons, feature accents |
| **Tertiary Gradient** | `#4A5FC7` → `#6B73C1` | Financial, mental & personal module visualizations |
| **Sidebar Surface** | `#FFFFFF` (280px wide) | High-contrast slide-out navigation drawer |
| **Typography** | `Inter` (300–700) | Loaded via Google Fonts with system sans-serif fallback |
| **Responsive Breakpoints** | `1024px` · `768px` · `480px` | Consistent across all 6 stylesheets (3 `@media` blocks each) |

### Interactive JavaScript Capabilities
- **Slide-out Sidebar Controller** — Toggles via menu button, closes automatically on link click or outside click.
- **Scroll-Spy & Section Indicator** — Dynamically updates the floating `Section: ...` badge on `index.html` based on scroll position.
- **Reveal Animations** — `IntersectionObserver` triggers staggered fade-and-lift animations on `.section` and `.skill-tag` elements.
- **Animated Stat Counters** — Smooth `requestAnimationFrame` count-up animations on `academic.html` hero stats (`500+`, `10K+`, `95%`).
- **Material-Style Ripple Effect** — Programmatically injects and cleans up ripple elements on CTA and tool buttons.
- **Performance Telemetry** — Measures and logs page load latency via `performance.now()` to browser DevTools.
- **Mood Selection State** — Interactive state switching for mood buttons inside `mental.html`.

---

## 📂 Project Structure

```text
DE-Sem-5-main/
├── index.html                  # Primary landing hub & overview page
├── styles.css                  # Hub stylesheet (1,384 lines)
├── script.js                   # Hub JS controller (sidebar, scroll spy, observers, ripple)
│
├── academic.html / .css / .js  # Academic & Career Growth module
├── personal.html / .css        # Personal Growth & Productivity module
├── mental.html / .css / .js    # Mental Health & Emotional Support module
├── financial.html / .css / .js # Financial Growth module
├── creative.html / .css / .js  # Creative, Hobbies, Writing & Coding module
│
├── imagescard1.png             # Hero visual card 1 (~781 KB)
├── imagescard2.png             # Hero visual card 2 (~949 KB)
├── imagescard3.png             # Hero visual card 3 (~1.02 MB)
├── imagescard4.png             # Overview visual card (~667 KB)
│
├── Launch_Crux.bat             # One-click prerequisite checker & local server launcher
└── README.md                   # This documentation
```

> **Note:** The folder also retains original development artifacts (`academic.zip`, `argv.json`, `ide_state.json`, `extensions/extensions.json`) which are not required at runtime.

---

## 🚀 Quick Start (One-Click Launch)

### Option 1: Double-Click Launcher (Recommended for Windows Demos)
Simply double-click **[`Launch_Crux.bat`](Launch_Crux.bat)** in File Explorer.

What it does automatically:
1. Verifies all required HTML, CSS, JS, and image assets are present.
2. Checks internet availability for CDN resources (Google Fonts & Font Awesome).
3. Checks for a local HTTP server runtime (**Python** or **Node.js**).
   - If neither is installed, asks whether you'd like to install Python via `winget`—or launch `index.html` directly with zero installs.
4. Confirms no backend/database setup is needed.
5. Automatically selects a free port (`8080`, falling back to `8081`–`8085`), starts the local static server, and opens **`http://localhost:<port>/index.html`** in your default browser.

### Option 2: Manual Launch

```bash
# Using Python 3 (recommended)
python -m http.server 8080

# Or using Node.js
npx serve -l 8080 .
```

Then visit **`http://localhost:8080/index.html`**.

You can also open `index.html` directly in any modern browser (Chrome, Edge, Firefox, Safari)—no compilation or `npm install` needed.

---

## ✅ Prerequisites

| Requirement | Status | Purpose |
| :--- | :--- | :--- |
| Modern Web Browser | **Required** | Chrome / Edge / Firefox / Safari |
| Internet Connection | Optional | Loads `Inter` font & Font Awesome icons from CDNs |
| Python 3 or Node.js | Optional | Serves files over `http://localhost` instead of `file://` |
| Backend / Database | **Not Required** | Pure client-side static application |

---

## 🔍 Engineering Audit & Roadmap

A transparent audit of the current codebase—ideal for discussing architectural trade-offs and production readiness during technical interviews:

### Current Observations (Honest Code Audit)
1. **Missing `personal.js`:** [`personal.html`](personal.html) references `<script src="personal.js"></script>`, which is not currently present in the directory. Because of that, the slide-out menu toggle and button ripples do not execute on `personal.html`.
2. **Scroll Navbar Selector Mismatch:** [`script.js`](script.js) attaches a scroll listener targeting `.navbar`, whereas [`index.html`](index.html) defines `<header class="header">`. Refactoring the selector eliminates a console `TypeError` on scroll.
3. **Shared Shell Duplication:** Header, sidebar, and footer markup and CSS resets are duplicated across all 6 pages. Moving to a shared stylesheet or component framework (React/Next.js/Web Components) would eliminate redundancy.
4. **Placeholder Data & Dead Links:** Hero statistics, testimonials, and service prices are static mock data, and action buttons currently route back to anchor sections (`index.html#academic`, etc.) instead of authenticated flows.
5. **External CDN Dependency:** Font Awesome and `Inter` rely on external CDNs; bundling them locally would guarantee 100% offline reliability.
6. **Footer Branding Cleanup:** The footer copyright line retains placeholder text (`"Powered and secured by Wix"` / `2035`).

### Production Evolution Roadmap
```mermaid
flowchart LR
    V1["v1.0 (Current)<br/>Static Multi-Page<br/>HTML / CSS / JS Prototype"]
    V2["v2.0 (Frontend Refactor)<br/>Shared Layout Components<br/>localStorage State + Fixes"]
    V3["v3.0 (Full-Stack)<br/>Node/FastAPI Backend<br/>PostgreSQL + JWT Auth"]
    V4["v4.0 (AI Integration)<br/>LLM Study/Career Coach<br/>Sentiment Mood Analytics"]

    V1 --> V2 --> V3 --> V4

    style V1 fill:#4c1d95,stroke:#8B5CF6,color:#fff
    style V2 fill:#1e3a8a,stroke:#3b82f6,color:#fff
    style V3 fill:#065f46,stroke:#10b981,color:#fff
    style V4 fill:#7c2d12,stroke:#f97316,color:#fff
```

- **Short Term:** Add `personal.js`, fix `.navbar` → `.header` selector, extract shared CSS tokens into a `common.css` file, and replace placeholder footer/links.
- **Medium Term:** Persist mood logs, habit streaks, and tasks in `localStorage` or IndexedDB; add interactive Pomodoro timer and budget calculator widgets.
- **Long Term:** Introduce Next.js / React + REST API + PostgreSQL/Prisma + OAuth authentication + AI assistant endpoints for personalized learning plans, mood trend analysis, and financial insights.

---

## 🎯 Interview Talking Points

- **Why Vanilla HTML/CSS/JS?** Demonstrates zero-dependency performance, mastery of browser APIs (`IntersectionObserver`, `requestAnimationFrame`, `performance.now()`), and clear mental model of layout, specificity, and event delegation before abstracting with frameworks.
- **Responsive Design Strategy:** Mobile-first thinking using CSS Flexbox/Grid and consistent breakpoints (`1024px`, `768px`, `480px`) across every module.
- **Information Architecture:** Decomposing a broad life-management concept into 5 distinct, domain-focused modules accessible from both a central hub and a persistent drawer.
- **Scalability Discussion:** Ready to walk through migrating duplicated multi-page templates into reusable React/Next.js components, adding strict TypeScript types, automated accessibility audits (WCAG 2.1 AA), and a secure backend with real telemetry.

---

<div align="center">

**Built as Semester 5 Design Engineering Project (`DE-Sem-5`) · Crux Intelligent Workspace**

</div>

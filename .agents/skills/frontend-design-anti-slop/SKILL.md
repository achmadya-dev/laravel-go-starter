---
name: frontend-design-anti-slop
description: Anti-AI-slop frontend design engineering, state completeness, and browser verification loop for React, Inertia, Tailwind v4, and shadcn/ui. Use whenever creating or redesigning UI pages, layouts, forms, or components under resources/js/.
---

# Frontend Design Engineering & Anti-Slop Protocol

Never produce generic "AI slop" UI. Every page or component under `resources/js/` must feel intentional, domain-authentic, and functionally wired end-to-end.

## 1. Anti-Slop Blacklist (Forbidden by Default)

- **Visual clichés**: No unrequested purple/indigo text or background gradients, no decorative floating glow blobs, no gratuitous heavy glassmorphism (`backdrop-blur` + neon borders).
- **Cookie-cutter layouts**: No repetitive symmetrical 3-column feature grids with identical icon-title-paragraph cards; vary rhythm with clear typographic hierarchy, split layouts, tables, or focused workspaces.
- **Fake copy & dead UI**: No generic SaaS buzzwords ("Supercharge your workflow seamlessly"), no "Jane Doe" / "Acme Corp" / lorem ipsum placeholders, and no inert buttons (`onClick={() => {}}`).
- **Sluggish motion**: Avoid `transition-all` or slow decorative animations; keep micro-interactions crisp (`<= 150ms`) or omit them when clarity wins.

## 2. Design System & React Composition

- **Tokens first**: Use Tailwind v4 semantic tokens in `resources/css/app.css` (`bg-background`, `text-foreground`, `text-muted-foreground`, `border-border`, etc.) instead of hardcoded hex colors or arbitrary pixel widths (`w-[372px]`) unless matching a specific asset.
- **Reuse `shadcn/ui`**: Compose primitives from `resources/js/components/ui/` (`button`, `card`, `input`, `label`, `select`, `dialog`, `alert`, `badge`, `sidebar`, `sonner`). Install missing ones via `pnpm exec shadcn add <component>`.
- **Clean composition**: Prefer `children`/slots and focused subcomponents over adding many boolean flags (`isCompact`, `withHeader`, `noBorder`) to one monolithic component.
- **Real Inertia wiring**: Use `@inertiajs/react` `<Link>` for navigation and `<Form>` (or `useForm`) for mutations; bind server validation errors directly to form fields.

## 3. State Completeness Checklist

Every interactive view or data-driven page must explicitly handle all applicable states:
- **Loading**: Skeleton (`resources/js/components/ui/skeleton.tsx`) or pending button state (`processing` / `disabled`).
- **Empty**: Helpful empty state explaining what is missing and the next action.
- **Error**: Inline validation messages and recoverable error alert/banner.
- **Success**: Updated UI state and/or flash toast (`use-flash-toast.ts`).

## 4. Browser Verification Loop (For New Pages / Major UI Edits)

Do not consider a new page or major UI refactor finished until verified in a real browser (`tests/e2e/` or `pnpm run test:fullstack:capture`):
- Desktop (`1280px`) and mobile (`375px`) viewports checked—no clipped elements, broken flex wraps, or horizontal overflow.
- All interactive elements (links, forms, dialogs, tabs) are wired to real backend/Inertia routes or working state.
- Zero runtime console errors or uncaught page errors in Playwright (`page.on('pageerror', ...)` / `console`).

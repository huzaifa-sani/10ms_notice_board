# AI Usage Log

This document logs the development prompts and interactions with the AI coding assistant during the implementation of the **10 Minute School Notice Board App**.

## Prompt Log

1. **Repository Setup & Git History Reset:**
   - *Prompt:* Remove GitHub repo and previous commits, initialize a fresh repository, and make an initial commit.
   - *Result:* Removed old remote `origin`, reinitialized git repository, added all files, and made a clean initial commit.

2. **Feature Folder Structure:**
   - *Prompt:* Set up feature-first folder structure inside `lib/features` for the notice feature (`data`, `domain`, `presentation`).
   - *Result:* Created modular feature directories for models, datasources, repositories, entities, cubits, screens, and widgets.

3. **Notice Feature Implementation (Must-Haves & Bonus):**
   - *Prompt:* Implement the Notice 101 assessment requirements including mock API repository with 500ms delay, local JSON mock data, `All`/`Unread`/`Exams`/`Classes` filter chips, unread count badge, pull-to-refresh, optimistic mark-as-read on expand, rollback + retry on save failure, local storage read state persistence, loading skeleton, empty state, error state, bilingual EN/BN support, and light/dark theme.
   - *Result:* Implemented complete feature using Cubit state management, BLoC pattern, and AutoRoute.

4. **Code Quality & Static Analysis:**
   - *Prompt:* Analyze codebase and fix static analyzer warnings, unused imports, asset directory issues, and formatting.
   - *Result:* Cleaned up code, verified zero analyzer errors/warnings with `flutter analyze`.

5. **Granular Commits & Branch Sync:**
   - *Prompt:* Commit files granularly folder-by-folder / layer-by-layer, push to `huzaifa` and `main` branches, and synchronize both branches.
   - *Result:* Created structured commits per architectural layer, resolved branch divergences, and force-pushed successfully to GitHub.

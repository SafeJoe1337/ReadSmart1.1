# ReadSmart - eBook Reader App

## Overview

ReadSmart is a mobile eBook reader application for Flutter that allows users to read eBooks with features for highlighting text and bookmarking pages.

## Features

*   **eBook Library:** A screen that displays a list of available eBooks.
*   **eBook Reader:** A screen for reading the content of a selected eBook.
*   **Text Highlighting:** Users can select text within the reader and highlight it for future reference. The app supports merging of overlapping highlights.
*   **Bookmarking:** Users can bookmark their favorite pages and view them in a dedicated bookmarks screen. They can also remove bookmarks.
*   **Theme Toggle:** Light and dark mode support with a toggle in the main screen.

## Style and Design

The application follows modern design principles with a focus on a clean and intuitive user interface.

*   **Typography:** Expressive and readable fonts using the `google_fonts` package.
*   **Color Scheme:** A vibrant and energetic color palette based on Material 3's `ColorScheme.fromSeed`.
*   **Visual Effects:** Subtle use of shadows and textures to create a premium feel.
*   **Iconography:** Clear and intuitive icons to enhance user understanding.

## Implemented Steps

1.  **Project Setup:**
    *   Updated project name to "ReadSmart" and updated description.
    *   Disabled web support.
2.  **Basic UI Structure:**
    *   Removed the default counter application.
    *   Created a `BookListScreen` to display a list of eBooks.
    *   Created a `ReaderScreen` for reading eBook content.
3.  **Theming:**
    *   Implemented a Material 3 theme with a custom color scheme and typography using `google_fonts`.
    *   Added a theme provider to toggle between light and dark modes.
4.  **Dependencies:**
    *   Added `google_fonts` and `provider` packages.
5.  **Highlighting Feature:**
    *   Implemented text selection and highlighting in the `ReaderScreen`.
    *   Added a custom context menu for the "Highlight" action.
    *   Implemented logic to merge overlapping highlights.
6.  **Bookmarking Feature:**
    *   Created a `Bookmark` model and `BookmarkProvider` for state management.
    *   Added functionality to add/remove bookmarks in the `ReaderScreen`.
    *   Created a `BookmarksScreen` to display, navigate to, and delete saved bookmarks.
    *   Added navigation to the `BookmarksScreen` from the main `BookListScreen`.

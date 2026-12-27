# 5-minute React combo box

This is the deliberately small interview version: click to open a list, choose an item, and show the selection. It uses React state only—no UI libraries, effects, refs, or custom keyboard handling.
# Build the combo box app by hand

This guide walks through setting up this React app without a project generator or a coding agent. It uses Vite to serve and bundle the app.

## Prerequisites

Install Node.js and npm, then open a terminal in this directory. If starting from the repository root, run:

```sh
cd combo
```

For a new, empty directory, create it first with `mkdir combo`.

## 1. Set up the project

Create the npm project and install React and Vite:

```sh
npm init -y
npm install react react-dom
npm install --save-dev vite
```

Add the module type and scripts to `package.json`:

```sh
npm pkg set type=module scripts.dev=vite scripts.build="vite build" scripts.preview="vite preview"
```

The scripts let you start a local development server, create a production build, and preview that build.

## 2. Create the HTML entry point

Create `index.html` in the project root. The `root` element is where React will render, and the module script loads the JavaScript entry point.

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Pick a framework</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
```

## 3. Connect React to the page

Create `src/main.jsx`. It finds the root element, renders the `App` component, and imports the app's stylesheet.

```jsx
import React from "react";
import { createRoot } from "react-dom/client";
import App from "./App.jsx";
import "./style.css";

createRoot(document.getElementById("root")).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
);
```

## Start the app

This project already has its Vite and React setup. From this directory, run:

```sh
npm install
npm run dev
```

In an interview, assume the React starter is provided and spend the time on the component, not recreating the build setup.

## Implement the picker

In `src/App.jsx`:

1. Make a short array of options.
2. Add `isOpen` and `selected` state with `useState`.
3. Toggle the list from the trigger button.
4. When an option is clicked, save it and close the list.

```jsx
import { useState } from "react";

const frameworks = ["React", "Vue", "Angular", "Svelte"];

export default function App() {
  const [isOpen, setIsOpen] = useState(false);
  const [selected, setSelected] = useState("");

  return (
    <main>
      <h1>Choose a framework</h1>
      <button
        type="button"
        aria-expanded={isOpen}
        onClick={() => setIsOpen((open) => !open)}
      >
        {selected || "Select an item"}
      </button>

      {isOpen && (
        <ul>
          {frameworks.map((framework) => (
            <li key={framework}>
              <button
                type="button"
                onClick={() => {
                  setSelected(framework);
                  setIsOpen(false);
                }}
              >
                {framework}
              </button>
            </li>
          ))}
        </ul>
      )}

      {selected && <p aria-live="polite">Selected: {selected}</p>}
    </main>
  );
}
```

The version in this repository adds a small amount of CSS in [src/style.css](./src/style.css) and class names in [src/App.jsx](./src/App.jsx). Add polish only after the open/select behavior works. Outside-click dismissal, Escape handling, search, and animations are intentionally left out to keep the exercise focused.

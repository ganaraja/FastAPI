# 5-minute React combo box

This is the deliberately small interview version: click to open a list, choose an item, and show the selection. It uses React state only—no UI libraries, effects, refs, or custom keyboard handling.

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

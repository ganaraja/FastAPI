import { useState } from "react";

const frameworks = ["React", "Vue", "Angular", "Svelte"];

export default function App() {
  const [isOpen, setIsOpen] = useState(false);
  const [selected, setSelected] = useState("");

  return (
    <main className="app">
      <h1>Choose a framework</h1>
      <div className="combo">
        <button
          className="trigger"
          type="button"
          aria-expanded={isOpen}
          onClick={() => setIsOpen((open) => !open)}
        >
          {selected || "Select an item"} <span aria-hidden="true">▾</span>
        </button>

        {isOpen && (
          <ul className="options">
            {frameworks.map((framework) => (
              <li key={framework}>
                <button
                  className="option"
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
      </div>

      {selected && <p aria-live="polite">Selected: {selected}</p>}
    </main>
  );
}

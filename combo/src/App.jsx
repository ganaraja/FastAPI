import { useEffect, useRef, useState } from "react";

const frameworks = [
  { name: "React", detail: "Build user interfaces", mark: "R", color: "react" },
  { name: "Vue", detail: "The progressive framework", mark: "V", color: "vue" },
  { name: "Angular", detail: "The web development platform", mark: "A", color: "angular" },
  { name: "Svelte", detail: "Cybernetically enhanced apps", mark: "S", color: "svelte" },
  { name: "Solid", detail: "Simple and performant", mark: "S", color: "solid" },
];

export default function App() {
  const [isOpen, setIsOpen] = useState(false);
  const [selected, setSelected] = useState(null);
  const comboRef = useRef(null);

  useEffect(() => {
    function handlePointerDown(event) {
      if (!comboRef.current?.contains(event.target)) {
        setIsOpen(false);
      }
    }

    function handleKeyDown(event) {
      if (event.key === "Escape") {
        setIsOpen(false);
      }
    }

    document.addEventListener("pointerdown", handlePointerDown);
    document.addEventListener("keydown", handleKeyDown);
    return () => {
      document.removeEventListener("pointerdown", handlePointerDown);
      document.removeEventListener("keydown", handleKeyDown);
    };
  }, []);

  function chooseFramework(framework) {
    setSelected(framework);
    setIsOpen(false);
  }

  return (
    <main className="page">
      <div className="ambient ambient-one" />
      <div className="ambient ambient-two" />

      <section className="picker-card" aria-labelledby="page-title">
        <div className="eyebrow">
          <span className="eyebrow-dot" />
          THE FRONTEND FIELD GUIDE
        </div>
        <h1 id="page-title">Find your<br /><span>next framework.</span></h1>
        <p className="intro">
          Every great project starts with a good choice. Pick a framework to
          explore.
        </p>

        <div className="field">
          <label htmlFor="framework-picker">YOUR FRAMEWORK</label>
          <div className="combo" ref={comboRef}>
            <button
              id="framework-picker"
              className={`combo-trigger${isOpen ? " is-open" : ""}`}
              type="button"
              aria-haspopup="listbox"
              aria-expanded={isOpen}
              aria-controls="framework-options"
              onClick={() => setIsOpen((open) => !open)}
            >
              <span className="trigger-content">
                {selected ? (
                  <>
                    <span className={`framework-mark ${selected.color}`}>
                      {selected.mark}
                    </span>
                    <span className="selected-name">{selected.name}</span>
                  </>
                ) : (
                  <span className="placeholder">Choose a framework</span>
                )}
              </span>
              <svg
                className={`chevron${isOpen ? " rotated" : ""}`}
                viewBox="0 0 20 20"
                aria-hidden="true"
              >
                <path d="m5 7.5 5 5 5-5" />
              </svg>
            </button>

            {isOpen && (
              <ul
                className="options"
                id="framework-options"
                role="listbox"
                aria-label="Frameworks"
              >
                {frameworks.map((framework) => (
                  <li key={framework.name} role="presentation">
                    <button
                      className={`option${selected?.name === framework.name ? " selected" : ""}`}
                      type="button"
                      role="option"
                      aria-selected={selected?.name === framework.name}
                      onClick={() => chooseFramework(framework)}
                    >
                      <span className={`framework-mark ${framework.color}`}>
                        {framework.mark}
                      </span>
                      <span className="option-copy">
                        <span className="option-name">{framework.name}</span>
                        <span className="option-detail">{framework.detail}</span>
                      </span>
                      {selected?.name === framework.name && (
                        <svg className="check" viewBox="0 0 20 20" aria-hidden="true">
                          <path d="m4 10 4 4 8-8" />
                        </svg>
                      )}
                    </button>
                  </li>
                ))}
              </ul>
            )}
          </div>
          <span className="field-hint">Select one to get started</span>
        </div>

        {selected ? (
          <div className="selection-note" role="status">
            <span className="status-check">✓</span>
            <span><strong>{selected.name}</strong> — a lovely choice.</span>
          </div>
        ) : (
          <div className="card-footer">
            <span>5 thoughtfully picked options</span>
            <span className="footer-sparkle" aria-hidden="true">✳</span>
          </div>
        )}
      </section>

      <footer className="page-footer">
        <span>MADE FOR THE CURIOUS</span>
        <span className="footer-line" />
        <span>01 / 05</span>
      </footer>
    </main>
  );
}

import type { CSSProperties } from "react";

type Flake = {
  id: number;
  left: number;
  size: number;
  duration: number;
  delay: number;
  drift: number;
  sway: number;
  opacity: number;
};

const FLAKE_COUNT = 44;

/**
 * Genera copos deterministas para que el HTML del servidor y el del cliente
 * coincidan y no haya errores de hidratación.
 */
function createFlakes(count: number): Flake[] {
  let seed = 20251205;

  const random = () => {
    seed = (seed * 1664525 + 1013904223) % 4294967296;
    return seed / 4294967296;
  };

  return Array.from({ length: count }, (_, id) => ({
    id,
    left: Math.round(random() * 1000) / 10,
    size: Math.round(8 + random() * 14),
    duration: Math.round((9 + random() * 12) * 10) / 10,
    delay: -Math.round(random() * 20 * 10) / 10,
    drift: Math.round((random() - 0.5) * 160),
    sway: Math.round((2.5 + random() * 3) * 10) / 10,
    opacity: Math.round((0.45 + random() * 0.5) * 100) / 100,
  }));
}

const FLAKES = createFlakes(FLAKE_COUNT);

export function Snowfall() {
  return (
    <div
      className="snowfall pointer-events-none fixed inset-0 z-30 overflow-hidden"
      aria-hidden="true"
    >
      {FLAKES.map((flake) => (
        <span
          key={flake.id}
          className="snowflake absolute top-0 block"
          style={
            {
              left: `${flake.left}%`,
              opacity: flake.opacity,
              animation: `snow-fall ${flake.duration}s linear ${flake.delay}s infinite`,
              "--snow-drift": `${flake.drift}px`,
            } as CSSProperties
          }
        >
          <span
            className="block leading-none text-white"
            style={{
              fontSize: `${flake.size}px`,
              textShadow:
                "0 1px 3px rgba(11, 42, 74, 0.45), 0 0 6px rgba(142, 230, 216, 0.55)",
              animation: `snow-sway ${flake.sway}s ease-in-out ${flake.delay}s infinite alternate`,
            }}
          >
            ❄
          </span>
        </span>
      ))}
    </div>
  );
}

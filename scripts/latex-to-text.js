"use strict";

/**
 * Convierte texto con fórmulas LaTeX (como el que guarda el banco de
 * ejercicios) a texto Unicode legible dentro de un documento Word.
 *
 * A diferencia de `src/lib/latex-plain.ts`, conserva los símbolos
 * matemáticos (`π`, `√`, `≤`, `²`, `³`, `−`) porque Word sí puede
 * imprimirlos con una fuente estándar.
 */
function latexToText(value) {
  return String(value ?? "")
    .replace(/\$\$([\s\S]+?)\$\$/g, (_match, math) => convertMath(math))
    .replace(/\$([^$]+?)\$/g, (_match, math) => convertMath(math))
    .replace(/[ \t]+/g, " ")
    .trim();
}

const SUPERSCRIPT = {
  0: "⁰",
  1: "¹",
  2: "²",
  3: "³",
  4: "⁴",
  5: "⁵",
  6: "⁶",
  7: "⁷",
  8: "⁸",
  9: "⁹",
  "+": "⁺",
  "-": "⁻",
  "−": "⁻",
  "=": "⁼",
  "(": "⁽",
  ")": "⁾",
  n: "ⁿ",
  i: "ⁱ",
};

const SUBSCRIPT = {
  0: "₀",
  1: "₁",
  2: "₂",
  3: "₃",
  4: "₄",
  5: "₅",
  6: "₆",
  7: "₇",
  8: "₈",
  9: "₉",
  "+": "₊",
  "-": "₋",
  "−": "₋",
  "=": "₌",
  "(": "₍",
  ")": "₎",
};

const COMMANDS = {
  "\\cdot": "·",
  "\\times": "×",
  "\\div": "÷",
  "\\pm": "±",
  "\\mp": "∓",
  "\\leq": "≤",
  "\\le": "≤",
  "\\geq": "≥",
  "\\ge": "≥",
  "\\neq": "≠",
  "\\ne": "≠",
  "\\approx": "≈",
  "\\equiv": "≡",
  "\\leq": "≤",
  "\\infty": "∞",
  "\\pi": "π",
  "\\theta": "θ",
  "\\alpha": "α",
  "\\beta": "β",
  "\\gamma": "γ",
  "\\lambda": "λ",
  "\\mu": "μ",
  "\\Delta": "Δ",
  "\\Omega": "Ω",
  "\\angle": "∠",
  "\\degree": "°",
  "\\circ": "°",
  "\\sen": "sen ",
  "\\sin": "sen ",
  "\\cos": "cos ",
  "\\tan": "tan ",
  "\\cot": "cot ",
  "\\sec": "sec ",
  "\\csc": "csc ",
  "\\arcsin": "arcsen ",
  "\\arccos": "arccos ",
  "\\arctan": "arctan ",
  "\\log": "log ",
  "\\ln": "ln ",
  "\\quad": " ",
  "\\qquad": "  ",
  "\\,": " ",
  "\\;": " ",
  "\\:": " ",
  "\\!": "",
  "\\%": "%",
  "\\&": "&",
  "\\_": "_",
  "\\#": "#",
  "\\{": "{",
  "\\}": "}",
};

function convertMath(input) {
  let text = input;

  // Comandos con argumentos. Se repiten para admitir anidamientos
  // sencillos como \frac{\sqrt{2}}{2}.
  text = replaceCommand(text, "frac", 2, (a, b) => `(${a})/(${b})`);
  text = replaceCommand(text, "dfrac", 2, (a, b) => `(${a})/(${b})`);
  text = replaceCommand(text, "tfrac", 2, (a, b) => `(${a})/(${b})`);
  text = replaceCommand(text, "sqrt", 1, (a) => `√(${a})`);
  text = replaceCommand(text, "operatorname", 1, (a) => a);
  text = replaceCommand(text, "mathrm", 1, (a) => a);
  text = replaceCommand(text, "mathbf", 1, (a) => a);
  text = replaceCommand(text, "text", 1, (a) => a);
  text = replaceCommand(text, "textbf", 1, (a) => a);

  // Delimitadores invisibles.
  text = text.replace(/\\left/g, "").replace(/\\right/g, "");
  text = text.replace(/\\displaystyle/g, "");

  // Exponentes y subíndices.
  text = text.replace(/\^\{?\\circ\}?/g, "°");
  text = text.replace(/\_\{?\\circ\}?/g, "°");
  text = text.replace(/\^\{([^{}]*)\}/g, (_m, group) => toScript(group, SUPERSCRIPT, "^"));
  text = text.replace(/\_\{([^{}]*)\}/g, (_m, group) => toScript(group, SUBSCRIPT, "_"));
  text = text.replace(/\^(\d)/g, (_m, digit) => SUPERSCRIPT[digit] ?? `^${digit}`);
  text = text.replace(/\_(\d)/g, (_m, digit) => SUBSCRIPT[digit] ?? `_${digit}`);

  // Comandos sin argumentos.
  for (const [command, replacement] of Object.entries(COMMANDS)) {
    text = text.split(command).join(replacement);
  }

  // Cualquier comando restante se elimina.
  text = text.replace(/\\[a-zA-Z]+/g, "");

  // Signo menos tipográfico y limpieza de espacios.
  text = text.replace(/-/g, "−");
  text = text.replace(/\s+/g, " ").trim();

  return text;
}

function toScript(group, table, marker) {
  const chars = [...group];

  if (chars.length > 0 && chars.every((char) => table[char])) {
    return chars.map((char) => table[char]).join("");
  }

  return `${marker}(${group})`;
}

function replaceCommand(text, name, arity, build) {
  const suffix = arity === 2 ? "\\{([^{}]*)\\}" : "";
  const pattern = new RegExp(`\\\\${name}\\{([^{}]*)\\}`.concat(suffix));
  let result = text;

  for (let guard = 0; guard < 100; guard += 1) {
    const next = result.replace(pattern, (_match, first, second) =>
      arity === 2 ? build(first, second) : build(first),
    );

    if (next === result) break;
    result = next;
  }

  return result;
}

module.exports = { latexToText, convertMath };

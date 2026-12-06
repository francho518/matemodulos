"use strict";

/**
 * Genera dos módulos de 100 ejercicios de límites:
 *
 *   1. Límites por factorización
 *      Límites de funciones racionales con indeterminación 0/0 que se
 *      resuelven factorizando numerador y denominador.
 *
 *   2. Límites por factorización y racionalización
 *      Mitad factorización y mitad racionalización (o ambas técnicas
 *      combinadas), con expresiones que incluyen raíces cuadradas.
 *
 * Cada ejercicio tiene respuesta numérica exacta (entera o fraccionaria)
 * y se verifica evaluando la función original cerca del punto límite.
 *
 * Salidas:
 *   supabase/seed-limites-factorizacion-100.sql
 *   supabase/seed-limites-factorizacion-racionalizacion-100.sql
 *
 * Uso:
 *   node scripts/generar-seeds-limites.js
 */

const fs = require("fs");
const path = require("path");

const ROOT = path.join(__dirname, "..");
const SUPABASE = path.join(ROOT, "supabase");

// ---------------------------------------------------------------------------
// Aritmética exacta de fracciones
// ---------------------------------------------------------------------------
function gcd(a, b) {
  a = Math.abs(a);
  b = Math.abs(b);

  while (b) {
    const next = a % b;
    a = b;
    b = next;
  }

  return a || 1;
}

function Q(n, d = 1) {
  if (!Number.isFinite(n) || !Number.isFinite(d)) {
    throw new Error(`Fracción no finita: ${n}/${d}`);
  }

  if (d === 0) throw new Error("División por cero");

  if (d < 0) {
    n = -n;
    d = -d;
  }

  const factor = gcd(n, d);

  return { n: n / factor, d: d / factor };
}

const numQ = (q) => q.n / q.d;
const isInteger = (q) => q.d === 1;

function answerLatex(q) {
  if (q.d === 1) return String(q.n);

  const sign = q.n < 0 ? "-" : "";

  return `${sign}\\frac{${Math.abs(q.n)}}{${q.d}}`;
}

function sqlNumber(q) {
  if (q.d === 1) return String(q.n);

  return numQ(q).toFixed(6).replace(/0+$/, "").replace(/\.$/, "");
}

function sqlTolerance(q) {
  // Si el denominador solo tiene factores 2 y 5, el decimal es exacto.
  let rest = q.d;

  while (rest % 2 === 0) rest /= 2;
  while (rest % 5 === 0) rest /= 5;

  return rest === 1 ? "0.000001" : "0.001";
}

// ---------------------------------------------------------------------------
// Verificación numérica del límite
// ---------------------------------------------------------------------------
function verifyLimit(exercise) {
  const eps = 1e-6;
  const threshold = Math.max(0.01, Math.abs(exercise.exact) * 1e-4);

  for (const sign of [1, -1]) {
    const x = exercise.a + sign * eps;
    const value = exercise.f(x);

    if (!Number.isFinite(value)) {
      throw new Error(
        `Valor no finito al verificar: ${exercise.prompt}`,
      );
    }

    if (Math.abs(value - exercise.exact) > threshold) {
      throw new Error(
        `Verificación fallida en "${exercise.prompt}": ` +
          `se esperaba ${exercise.exact} y se obtuvo ${value}.`,
      );
    }
  }
}

// ---------------------------------------------------------------------------
// Construcción de ejercicios
// ---------------------------------------------------------------------------
function makeExercise({ a, prompt, answer, explanation, f }) {
  const exact = numQ(answer);

  if (!Number.isFinite(exact)) {
    throw new Error(`Respuesta no finita en: ${prompt}`);
  }

  return {
    a,
    prompt,
    answer,
    answerSql: sqlNumber(answer),
    toleranceSql: sqlTolerance(answer),
    exact,
    explanation,
    f,
  };
}

function addExercise(list, prompts, exercise) {
  if (prompts.has(exercise.prompt)) {
    throw new Error(`Ejercicio duplicado: ${exercise.prompt}`);
  }

  prompts.add(exercise.prompt);
  list.push(exercise);
}

// ---------------------------------------------------------------------------
// Módulo 1 · Límites por factorización
// ---------------------------------------------------------------------------
function moduloFactorizacion() {
  const out = [];
  const prompts = new Set();

  // 1. Diferencia de cuadrados: (x² - a²)/(x - a) → 2a.
  for (const a of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) {
    const a2 = a * a;

    addExercise(out, prompts, makeExercise({
      a,
      prompt: `Calcula $\\lim_{x \\to ${a}} \\frac{x^{2} - ${a2}}{x - ${a}}$.`,
      answer: Q(2 * a),
      explanation:
        `Factorizamos la diferencia de cuadrados: ` +
        `$x^{2} - ${a2} = (x - ${a})(x + ${a})$. ` +
        `Como $x \\neq ${a}$ en el límite, cancelamos $x - ${a}$ y evaluamos: ` +
        `$\\lim_{x \\to ${a}} (x + ${a}) = ${2 * a}$.`,
      f: (x) => (x * x - a2) / (x - a),
    }));
  }

  // 2. Trinomio factorizable: (x² - (a+b)x + ab)/(x - a) → a - b.
  for (const [a, b] of [
    [3, 1],
    [4, 1],
    [5, 2],
    [5, 3],
    [6, 2],
    [6, 4],
    [7, 3],
    [8, 5],
    [9, 2],
    [10, 6],
  ]) {
    const sum = a + b;
    const product = a * b;
    const answer = Q(a - b);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{2} - ${sum}x + ${product}}{x - ${a}}$.`,
      answer,
      explanation:
        `El numerador se factoriza como $(x - ${a})(x - ${b})$. ` +
        `Al cancelar $x - ${a}$ queda ` +
        `$\\lim_{x \\to ${a}} (x - ${b}) = ${a} - ${b} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x - sum * x + product) / (x - a),
    }));
  }

  // 3. Diferencia de cubos: (x³ - a³)/(x - a) → 3a².
  for (const a of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) {
    const a2 = a * a;
    const a3 = a2 * a;

    addExercise(out, prompts, makeExercise({
      a,
      prompt: `Calcula $\\lim_{x \\to ${a}} \\frac{x^{3} - ${a3}}{x - ${a}}$.`,
      answer: Q(3 * a2),
      explanation:
        `Usamos la diferencia de cubos: ` +
        `$x^{3} - ${a3} = (x - ${a})(x^{2} + ${a}x + ${a2})$. ` +
        `Cancelamos $x - ${a}$ y evaluamos en $x = ${a}$: ` +
        `$${a2} + ${a2} + ${a2} = ${3 * a2}$.`,
      f: (x) => (x * x * x - a3) / (x - a),
    }));
  }

  // 4. Cubo entre cuadrática: (x³ - a³)/(x² - a²) → 3a/2.
  for (const a of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) {
    const a2 = a * a;
    const a3 = a2 * a;
    const answer = Q(3 * a, 2);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{3} - ${a3}}{x^{2} - ${a2}}$.`,
      answer,
      explanation:
        `Factorizamos numerador y denominador: ` +
        `$x^{3} - ${a3} = (x - ${a})(x^{2} + ${a}x + ${a2})$ y ` +
        `$x^{2} - ${a2} = (x - ${a})(x + ${a})$. ` +
        `Al cancelar $x - ${a}$ queda ` +
        `$\\frac{x^{2} + ${a}x + ${a2}}{x + ${a}}$. ` +
        `Evaluando en $x = ${a}$: ` +
        `$\\frac{${3 * a2}}{${2 * a}} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x * x - a3) / (x * x - a2),
    }));
  }

  // 5. Cuadrática entre cuadrática: (x² - a²)/(x² - (a+b)x + ab).
  for (const [a, b] of [
    [2, 1],
    [3, 1],
    [3, 2],
    [4, 2],
    [4, 3],
    [5, 3],
    [6, 3],
    [6, 4],
    [6, 5],
    [8, 4],
  ]) {
    const a2 = a * a;
    const sum = a + b;
    const product = a * b;
    const answer = Q((2 * a) / (a - b));

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{2} - ${a2}}{x^{2} - ${sum}x + ${product}}$.`,
      answer,
      explanation:
        `El numerador es $(x - ${a})(x + ${a})$ y el denominador es ` +
        `$(x - ${a})(x - ${b})$. Cancelamos $x - ${a}$: ` +
        `$\\lim_{x \\to ${a}} \\frac{x + ${a}}{x - ${b}} = ` +
        `\\frac{${2 * a}}{${a - b}} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x - a2) / (x * x - sum * x + product),
    }));
  }

  // 6. Diferencia de cuadrados con coeficiente: (kx² - ka²)/(x - a) → 2ka.
  for (const [k, a] of [
    [2, 1],
    [2, 3],
    [3, 1],
    [3, 2],
    [3, 4],
    [4, 1],
    [4, 2],
    [4, 5],
    [5, 1],
    [5, 3],
  ]) {
    const a2 = a * a;
    const answer = Q(2 * k * a);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{${k}x^{2} - ${k * a2}}{x - ${a}}$.`,
      answer,
      explanation:
        `Factorizamos $${k}x^{2} - ${k * a2} = ` +
        `${k}(x - ${a})(x + ${a})$. Cancelamos $x - ${a}$: ` +
        `$\\lim_{x \\to ${a}} ${k}(x + ${a}) = ` +
        `${k} \\cdot ${2 * a} = ${answerLatex(answer)}$.`,
      f: (x) => (k * x * x - k * a2) / (x - a),
    }));
  }

  // 7. Suma de cubos: (x³ + a³)/(x + a) con x → -a → 3a².
  for (const a of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) {
    const a2 = a * a;
    const a3 = a2 * a;

    addExercise(out, prompts, makeExercise({
      a: -a,
      prompt:
        `Calcula $\\lim_{x \\to -${a}} ` +
        `\\frac{x^{3} + ${a3}}{x + ${a}}$.`,
      answer: Q(3 * a2),
      explanation:
        `Usamos la suma de cubos: ` +
        `$x^{3} + ${a3} = (x + ${a})(x^{2} - ${a}x + ${a2})$. ` +
        `Cancelamos $x + ${a}$ y evaluamos en $x = -${a}$: ` +
        `$${a2} + ${a2} + ${a2} = ${3 * a2}$.`,
      f: (x) => (x * x * x + a3) / (x + a),
    }));
  }

  // 8. Factor común: (x³ - a²x)/(x - a) → 2a².
  for (const a of [2, 3, 4, 5, 6, 7, 8, 9, 10, 11]) {
    const a2 = a * a;
    const answer = Q(2 * a2);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{3} - ${a2}x}{x - ${a}}$.`,
      answer,
      explanation:
        `Extraemos factor común: $x^{3} - ${a2}x = x(x - ${a})(x + ${a})$. ` +
        `Cancelamos $x - ${a}$ y evaluamos en $x = ${a}$: ` +
        `$${a} \\cdot ${2 * a} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x * x - a2 * x) / (x - a),
    }));
  }

  // 9. Cuadrática con coeficiente: k(x - a)(x - r)/(x - a) → k(a - r).
  for (const [k, a, r] of [
    [2, 2, 1],
    [2, 4, 1],
    [3, 2, 1],
    [3, 5, 2],
    [4, 3, 1],
    [5, 2, 1],
    [5, 4, 2],
    [6, 3, 1],
    [6, 5, 2],
    [2, 5, 3],
  ]) {
    const sum = a + r;
    const product = a * r;
    const answer = Q(k * (a - r));

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{${k}x^{2} - ${k * sum}x + ${k * product}}{x - ${a}}$.`,
      answer,
      explanation:
        `El numerador es $${k}(x - ${a})(x - ${r}) = ` +
        `${k}x^{2} - ${k * sum}x + ${k * product}$. ` +
        `Cancelamos $x - ${a}$ y evaluamos: ` +
        `$${k}(${a} - ${r}) = ${answerLatex(answer)}$.`,
      f: (x) => (k * x * x - k * sum * x + k * product) / (x - a),
    }));
  }

  // 10. Cuarta potencia: (x⁴ - a⁴)/(x - a) → 4a³.
  for (const a of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) {
    const a2 = a * a;
    const a3 = a2 * a;
    const a4 = a3 * a;

    addExercise(out, prompts, makeExercise({
      a,
      prompt: `Calcula $\\lim_{x \\to ${a}} \\frac{x^{4} - ${a4}}{x - ${a}}$.`,
      answer: Q(4 * a3),
      explanation:
        `Factorizamos $x^{4} - ${a4} = ` +
        `(x - ${a})(x^{3} + ${a}x^{2} + ${a2}x + ${a3})$. ` +
        `Cancelamos $x - ${a}$ y evaluamos en $x = ${a}$: ` +
        `$${a3} + ${a3} + ${a3} + ${a3} = ${4 * a3}$.`,
      f: (x) => (x * x * x * x - a4) / (x - a),
    }));
  }

  return out;
}

// ---------------------------------------------------------------------------
// Módulo 2 · Límites por factorización y racionalización
// ---------------------------------------------------------------------------
function moduloFactorizacionRacionalizacion() {
  const out = [];
  const prompts = new Set();

  // 1. Diferencia de cuadrados: (x² - a²)/(x - a) → 2a.
  for (const a of [11, 12, 13, 14, 15, 16, 17, 18, 19, 20]) {
    const a2 = a * a;

    addExercise(out, prompts, makeExercise({
      a,
      prompt: `Calcula $\\lim_{x \\to ${a}} \\frac{x^{2} - ${a2}}{x - ${a}}$.`,
      answer: Q(2 * a),
      explanation:
        `Factorizamos la diferencia de cuadrados: ` +
        `$x^{2} - ${a2} = (x - ${a})(x + ${a})$. ` +
        `Cancelamos $x - ${a}$ y evaluamos: ` +
        `$\\lim_{x \\to ${a}} (x + ${a}) = ${2 * a}$.`,
      f: (x) => (x * x - a2) / (x - a),
    }));
  }

  // 2. Trinomio factorizable: (x² - (a+b)x + ab)/(x - a) → a - b.
  for (const [a, b] of [
    [6, 1],
    [7, 2],
    [8, 3],
    [9, 4],
    [10, 1],
    [11, 3],
    [12, 5],
    [13, 2],
    [14, 6],
    [15, 4],
  ]) {
    const sum = a + b;
    const product = a * b;
    const answer = Q(a - b);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{2} - ${sum}x + ${product}}{x - ${a}}$.`,
      answer,
      explanation:
        `El numerador se factoriza como $(x - ${a})(x - ${b})$. ` +
        `Al cancelar $x - ${a}$ queda ` +
        `$\\lim_{x \\to ${a}} (x - ${b}) = ${a} - ${b} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x - sum * x + product) / (x - a),
    }));
  }

  // 3. Diferencia de cubos: (x³ - a³)/(x - a) → 3a².
  for (const a of [11, 12, 13, 14, 15, 16, 17, 18, 19, 20]) {
    const a2 = a * a;
    const a3 = a2 * a;

    addExercise(out, prompts, makeExercise({
      a,
      prompt: `Calcula $\\lim_{x \\to ${a}} \\frac{x^{3} - ${a3}}{x - ${a}}$.`,
      answer: Q(3 * a2),
      explanation:
        `Usamos la diferencia de cubos: ` +
        `$x^{3} - ${a3} = (x - ${a})(x^{2} + ${a}x + ${a2})$. ` +
        `Cancelamos $x - ${a}$ y evaluamos en $x = ${a}$: ` +
        `$${a2} + ${a2} + ${a2} = ${3 * a2}$.`,
      f: (x) => (x * x * x - a3) / (x - a),
    }));
  }

  // 4. Cubo entre cuadrática: (x³ - a³)/(x² - a²) → 3a/2.
  for (const a of [11, 12, 13, 14, 15, 16, 17, 18, 19, 20]) {
    const a2 = a * a;
    const a3 = a2 * a;
    const answer = Q(3 * a, 2);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{3} - ${a3}}{x^{2} - ${a2}}$.`,
      answer,
      explanation:
        `Factorizamos numerador y denominador: ` +
        `$x^{3} - ${a3} = (x - ${a})(x^{2} + ${a}x + ${a2})$ y ` +
        `$x^{2} - ${a2} = (x - ${a})(x + ${a})$. ` +
        `Cancelamos $x - ${a}$ y evaluamos en $x = ${a}$: ` +
        `$\\frac{${3 * a2}}{${2 * a}} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x * x - a3) / (x * x - a2),
    }));
  }

  // 5. Cuarta potencia entre cuadrática: (x⁴ - a⁴)/(x² - a²) → 2a².
  for (const a of [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) {
    const a2 = a * a;
    const a4 = a2 * a2;
    const answer = Q(2 * a2);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{4} - ${a4}}{x^{2} - ${a2}}$.`,
      answer,
      explanation:
        `Factorizamos: $x^{4} - ${a4} = ` +
        `(x^{2} - ${a2})(x^{2} + ${a2})$. Al cancelar $x^{2} - ${a2}$ ` +
        `queda $x^{2} + ${a2}$. Evaluando en $x = ${a}$: ` +
        `$${a2} + ${a2} = ${answerLatex(answer)}$.`,
      f: (x) => (x * x * x * x - a4) / (x * x - a2),
    }));
  }

  // 6. Racionalización: (√x - √a)/(x - a) → 1/(2√a).
  for (const a of [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]) {
    const root = Math.sqrt(a);
    const answer = Q(1, 2 * root);
    const rootLatex = String(root);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{\\sqrt{x} - ${rootLatex}}{x - ${a}}$.`,
      answer,
      explanation:
        `Multiplicamos numerador y denominador por el conjugado ` +
        `$\\sqrt{x} + ${rootLatex}$: ` +
        `$\\frac{(\\sqrt{x} - ${rootLatex})(\\sqrt{x} + ${rootLatex})}` +
        `{(x - ${a})(\\sqrt{x} + ${rootLatex})} = ` +
        `\\frac{x - ${a}}{(x - ${a})(\\sqrt{x} + ${rootLatex})} = ` +
        `\\frac{1}{\\sqrt{x} + ${rootLatex}}$. ` +
        `Evaluando en $x = ${a}$: ` +
        `$\\frac{1}{${root} + ${root}} = ${answerLatex(answer)}$.`,
      f: (x) => (Math.sqrt(x) - root) / (x - a),
    }));
  }

  // 7. Racionalización del denominador: (x - a)/(√x - √a) → 2√a.
  for (const a of [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]) {
    const root = Math.sqrt(a);
    const answer = Q(2 * root);
    const rootLatex = String(root);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x - ${a}}{\\sqrt{x} - ${rootLatex}}$.`,
      answer,
      explanation:
        `Multiplicamos por el conjugado del denominador: ` +
        `$\\frac{(x - ${a})(\\sqrt{x} + ${rootLatex})}` +
        `{(\\sqrt{x} - ${rootLatex})(\\sqrt{x} + ${rootLatex})} = ` +
        `\\frac{(x - ${a})(\\sqrt{x} + ${rootLatex})}{x - ${a}} = ` +
        `\\sqrt{x} + ${rootLatex}$. ` +
        `Evaluando en $x = ${a}$: $${root} + ${root} = ${answerLatex(answer)}$.`,
      f: (x) => (x - a) / (Math.sqrt(x) - root),
    }));
  }

  // 8. Racionalización en x → 0: (√(x+k) - √k)/x → 1/(2√k).
  for (const k of [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]) {
    const root = Math.sqrt(k);
    const answer = Q(1, 2 * root);

    addExercise(out, prompts, makeExercise({
      a: 0,
      prompt:
        `Calcula $\\lim_{x \\to 0} ` +
        `\\frac{\\sqrt{x + ${k}} - ${root}}{x}$.`,
      answer,
      explanation:
        `Multiplicamos por el conjugado ` +
        `$\\sqrt{x + ${k}} + ${root}$: ` +
        `$\\frac{(\\sqrt{x + ${k}} - ${root})(\\sqrt{x + ${k}} + ${root})}` +
        `{x(\\sqrt{x + ${k}} + ${root})} = ` +
        `\\frac{x}{x(\\sqrt{x + ${k}} + ${root})} = ` +
        `\\frac{1}{\\sqrt{x + ${k}} + ${root}}$. ` +
        `En $x = 0$: $\\frac{1}{${root} + ${root}} = ${answerLatex(answer)}$.`,
      f: (x) => (Math.sqrt(x + k) - root) / x,
    }));
  }

  // 9. Racionalización con corrimiento: (√(x+k) - √(a+k))/(x - a).
  for (const [a, k] of [
    [3, 1],
    [8, 1],
    [15, 1],
    [5, 4],
    [12, 4],
    [7, 2],
    [14, 2],
    [4, 5],
    [11, 5],
    [6, 3],
  ]) {
    const root = Math.sqrt(a + k);
    const answer = Q(1, 2 * root);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{\\sqrt{x + ${k}} - ${root}}{x - ${a}}$.`,
      answer,
      explanation:
        `Multiplicamos por el conjugado ` +
        `$\\sqrt{x + ${k}} + ${root}$: ` +
        `$\\frac{(\\sqrt{x + ${k}} - ${root})(\\sqrt{x + ${k}} + ${root})}` +
        `{(x - ${a})(\\sqrt{x + ${k}} + ${root})} = ` +
        `\\frac{x - ${a}}{(x - ${a})(\\sqrt{x + ${k}} + ${root})}$. ` +
        `Al cancelar $x - ${a}$ y evaluar en $x = ${a}$: ` +
        `$\\frac{1}{${root} + ${root}} = ${answerLatex(answer)}$.`,
      f: (x) => (Math.sqrt(x + k) - root) / (x - a),
    }));
  }

  // 10. Factorización + racionalización: (x² - a²)/(√x - √a) → 4a√a.
  for (const a of [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]) {
    const root = Math.sqrt(a);
    const a2 = a * a;
    const answer = Q(4 * a * root);
    const rootLatex = String(root);

    addExercise(out, prompts, makeExercise({
      a,
      prompt:
        `Calcula $\\lim_{x \\to ${a}} ` +
        `\\frac{x^{2} - ${a2}}{\\sqrt{x} - ${rootLatex}}$.`,
      answer,
      explanation:
        `Factorizamos $x^{2} - ${a2} = (x - ${a})(x + ${a})$ y ` +
        `racionalizamos el denominador multiplicando por ` +
        `$\\sqrt{x} + ${rootLatex}$: ` +
        `$\\frac{(x - ${a})(x + ${a})(\\sqrt{x} + ${rootLatex})}{x - ${a}} = ` +
        `(x + ${a})(\\sqrt{x} + ${rootLatex})$. ` +
        `En $x = ${a}$: $(${2 * a})(${2 * root}) = ${answerLatex(answer)}$.`,
      f: (x) => (x * x - a2) / (Math.sqrt(x) - root),
    }));
  }

  return out;
}

// ---------------------------------------------------------------------------
// Generación del SQL
// ---------------------------------------------------------------------------
function escapeSql(text) {
  return String(text).replace(/'/g, "''");
}

function renderTuples(exercises) {
  return exercises
    .map((exercise, index) => {
      const order = index + 1;

      return `    (
      '${escapeSql(exercise.prompt)}',
      'numeric',
      null::jsonb,
      null::integer,
      ${exercise.answerSql}::numeric,
      ${exercise.toleranceSql}::numeric,
      '${escapeSql(exercise.explanation)}',
      ${order}
    )`;
    })
    .join(",\n");
}

function renderSeed({ title, slug, description, orderIndex, moduleNote, exercises }) {
  return `-- ============================================================
--  Matemódulos · ${title}
--
--  Requisitos:
--    1. Haber ejecutado schema.sql
--    2. Haber ejecutado migration-student-variants.sql
--
--  ${moduleNote}
--
--  IMPORTANTE: asígnalo a un grupo en Administración → Grupos
--  para que los estudiantes puedan verlo.
-- ============================================================

alter table public.modules
  add column if not exists randomize_exercises boolean not null default false,
  add column if not exists exercises_per_student integer not null default 0;

insert into public.modules (
  title,
  slug,
  description,
  order_index,
  is_published,
  randomize_exercises,
  exercises_per_student
)
values (
  '${escapeSql(title)}',
  '${slug}',
  '${escapeSql(description)}',
  ${orderIndex},
  true,
  false,
  0
)
on conflict (slug) do update
set title = excluded.title,
    description = excluded.description,
    order_index = excluded.order_index,
    is_published = excluded.is_published,
    randomize_exercises = excluded.randomize_exercises,
    exercises_per_student = excluded.exercises_per_student;

-- Solo inserta el banco si el módulo todavía no tiene ejercicios.
insert into public.exercises (
  module_id,
  prompt,
  type,
  options,
  correct_option,
  correct_answer,
  tolerance,
  explanation,
  order_index
)
select
  m.id,
  v.prompt,
  v.type,
  v.options,
  v.correct_option,
  v.correct_answer,
  v.tolerance,
  v.explanation,
  v.order_index
from (
  values
${renderTuples(exercises)}
) as v (
  prompt,
  type,
  options,
  correct_option,
  correct_answer,
  tolerance,
  explanation,
  order_index
)
cross join (
  select id from public.modules where slug = '${slug}'
) as m
where not exists (
  select 1
  from public.exercises e
  where e.module_id = m.id
);
`;
}

function main() {
  const factorizacion = moduloFactorizacion();
  const mixto = moduloFactorizacionRacionalizacion();

  for (const exercise of [...factorizacion, ...mixto]) {
    verifyLimit(exercise);
  }

  if (factorizacion.length !== 100) {
    throw new Error(
      `El módulo de factorización tiene ${factorizacion.length} ejercicios.`,
    );
  }

  if (mixto.length !== 100) {
    throw new Error(
      `El módulo mixto tiene ${mixto.length} ejercicios.`,
    );
  }

  const seeds = [
    {
      file: "seed-limites-factorizacion-100.sql",
      title: "Límites por factorización · 100 ejercicios",
      slug: "limites-factorizacion-100",
      description:
        "100 límites de funciones racionales con indeterminación 0/0 que se resuelven factorizando numerador y denominador para cancelar un factor común.",
      orderIndex: 11,
      moduleNote:
        "100 límites con respuesta numérica. Todas las funciones son racionales y la indeterminación se elimina exclusivamente factorizando. El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).",
      exercises: factorizacion,
    },
    {
      file: "seed-limites-factorizacion-racionalizacion-100.sql",
      title: "Límites por factorización y racionalización · 100 ejercicios",
      slug: "limites-factorizacion-racionalizacion-100",
      description:
        "100 límites que combinan factorización y racionalización: funciones racionales con indeterminación 0/0 y expresiones con raíces cuadradas resueltas con el conjugado.",
      orderIndex: 12,
      moduleNote:
        "100 límites con respuesta numérica: 50 se resuelven factorizando y 50 requieren racionalizar (algunos combinan ambas técnicas). El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).",
      exercises: mixto,
    },
  ];

  const results = seeds.map((seed) => {
    const sql = renderSeed(seed);
    const target = path.join(SUPABASE, seed.file);

    fs.writeFileSync(target, sql);

    return {
      file: seed.file,
      exercises: seed.exercises.length,
      bytes: Buffer.byteLength(sql),
    };
  });

  console.log("Seeds de límites:");
  for (const result of results) {
    console.log(
      `  ${result.file} · ${result.exercises} ejercicios · ` +
        `${(result.bytes / 1024).toFixed(1)} KB`,
    );
  }
  console.log("Todos los límites fueron verificados numéricamente.");
}

if (require.main === module) {
  main();
}

module.exports = {
  moduloFactorizacion,
  moduloFactorizacionRacionalizacion,
  verifyLimit,
};

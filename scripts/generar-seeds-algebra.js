"use strict";

/**
 * Genera dos módulos de 100 ejercicios de álgebra:
 *
 *   1. Expresiones algebraicas
 *      Simplificación de expresiones con opción múltiple: términos
 *      semejantes, propiedad distributiva, suma/resta de polinomios,
 *      multiplicación de monomios y producto de binomios.
 *
 *   2. Evaluación de expresiones algebraicas
 *      Sustitución numérica de valores en expresiones lineales,
 *      cuadráticas, con dos variables, distributivas, productos de
 *      binomios y expresiones racionales. Respuesta numérica.
 *
 * Cada pregunta de opción múltiple verifica que las cuatro opciones
 * sean distintas y que los distractores no sean equivalentes a la
 * respuesta correcta. Cada evaluación numérica se comprueba con
 * aritmética exacta de fracciones.
 *
 * Salidas:
 *   supabase/seed-expresiones-algebraicas-100.sql
 *   supabase/seed-evaluacion-expresiones-algebraicas-100.sql
 *
 * Uso:
 *   node scripts/generar-seeds-algebra.js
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
  let rest = q.d;

  while (rest % 2 === 0) rest /= 2;
  while (rest % 5 === 0) rest /= 5;

  return rest === 1 ? "0.000001" : "0.001";
}

// ---------------------------------------------------------------------------
// Utilidades de presentación
// ---------------------------------------------------------------------------
// Un término es { c, body }: coeficiente y cuerpo LaTeX (sin el coeficiente).
function joinTerms(terms) {
  let out = "";

  for (const term of terms) {
    if (!term.c) continue;

    const abs = Math.abs(term.c);
    const coefficient = term.body && abs === 1 ? "" : String(abs);
    const piece = `${coefficient}${term.body}`;

    if (!out) {
      out = term.c < 0 ? `-${piece}` : piece;
    } else {
      out += term.c < 0 ? ` - ${piece}` : ` + ${piece}`;
    }
  }

  return out || "0";
}

function linear(a, b) {
  return joinTerms([
    { c: a, body: "x" },
    { c: b, body: "" },
  ]);
}

function powerX(exponent) {
  return exponent === 1 ? "x" : `x^{${exponent}}`;
}

function signed(value) {
  return value < 0 ? `(${value})` : String(value);
}

function quadratic(a, b, c) {
  return joinTerms([
    { c: a, body: "x^{2}" },
    { c: b, body: "x" },
    { c: c, body: "" },
  ]);
}

function escapeSql(text) {
  return String(text).replace(/'/g, "''");
}

// ---------------------------------------------------------------------------
// Opción múltiple
// ---------------------------------------------------------------------------
const SAMPLE_POINTS = [-3, -2, -1, 0, 1, 2, 3, 4];

function makeChoice(candidate, position) {
  const all = [candidate.correct, ...candidate.distractors];

  if (all.length !== 4) {
    throw new Error(`Se esperaban 4 opciones en: ${candidate.prompt}`);
  }

  const seen = new Set();

  for (const option of all) {
    if (!option.latex || seen.has(option.latex)) {
      return null;
    }

    seen.add(option.latex);
  }

  for (const distractor of candidate.distractors) {
    let differs = false;

    for (const x of SAMPLE_POINTS) {
      if (
        Number.isFinite(distractor.f(x)) &&
        Math.abs(candidate.correct.f(x) - distractor.f(x)) > 1e-9
      ) {
        differs = true;
        break;
      }
    }

    if (!differs) return null;
  }

  const options = candidate.distractors.slice();
  options.splice(position, 0, candidate.correct);

  return {
    prompt: candidate.prompt,
    options: options.map((option) => `$${option.latex}$`),
    correctOption: position,
    explanation: candidate.explanation,
  };
}

function fillChoices(generator, count) {
  const pool = [];
  const prompts = new Set();
  const cap = count * 1000;

  for (const candidate of generator) {
    if (pool.length >= cap) break;
    if (prompts.has(candidate.prompt)) continue;

    prompts.add(candidate.prompt);
    pool.push(candidate);
  }

  if (pool.length < count) {
    throw new Error(
      `Solo se generaron ${pool.length} de ${count} preguntas de opción múltiple.`,
    );
  }

  const out = [];

  // Toma candidatos repartidos por todo el espacio de parámetros para que
  // las preguntas no se concentren en los primeros valores de los bucles.
  for (let i = 0; i < count && out.length < count; i += 1) {
    const start = Math.floor((i * pool.length) / count);
    let choice = null;

    for (let j = 0; j < 40 && !choice && start + j < pool.length; j += 1) {
      choice = makeChoice(pool[start + j], out.length % 4);
    }

    if (choice) out.push(choice);
  }

  if (out.length < count) {
    for (const candidate of pool) {
      if (out.length >= count) break;

      const choice = makeChoice(candidate, out.length % 4);

      if (choice) out.push(choice);
    }
  }

  if (out.length < count) {
    throw new Error(
      `Solo se generaron ${out.length} de ${count} preguntas de opción múltiple.`,
    );
  }

  return out;
}

// ---------------------------------------------------------------------------
// Módulo 1 · Expresiones algebraicas
// ---------------------------------------------------------------------------
function* genCombinarLineal() {
  for (let a = 2; a <= 9; a += 1) {
    for (let b = 2; b <= 9; b += 1) {
      for (let c = -9; c <= 9; c += 1) {
        if (c === 0 || a + b === 0) continue;

        const sum = a + b;

        yield {
          prompt: `Simplifica $${joinTerms([
            { c: a, body: "x" },
            { c: b, body: "x" },
            { c, body: "" },
          ])}$.`,
          correct: {
            latex: joinTerms([
              { c: sum, body: "x" },
              { c, body: "" },
            ]),
            f: (x) => sum * x + c,
          },
          distractors: [
            {
              latex: joinTerms([
                { c: a * b, body: "x" },
                { c, body: "" },
              ]),
              f: (x) => a * b * x + c,
            },
            {
              latex: joinTerms([
                { c: sum, body: "x" },
                { c: -c, body: "" },
              ]),
              f: (x) => sum * x - c,
            },
            {
              latex: joinTerms([{ c: sum + c, body: "x" }]),
              f: (x) => (sum + c) * x,
            },
          ],
          explanation:
            `Agrupamos los términos semejantes en $x$: ` +
            `$a x + b x = (a + b)x$. Con $a=${a}$ y $b=${b}$ queda ` +
            `$${sum}x$. El término constante $${c}$ se conserva. ` +
            `Resultado: $${joinTerms([
              { c: sum, body: "x" },
              { c, body: "" },
            ])}$.`,
        };
      }
    }
  }
}

function* genCombinarCuadratica() {
  for (let d = -9; d <= 9; d += 1) {
    for (let b = 1; b <= 6; b += 1) {
      for (let c2 = 1; c2 <= 6; c2 += 1) {
        for (let a = 1; a <= 6; a += 1) {
          if (d === 0 || a + c2 === 0) continue;

          const sumSquares = a + c2;

          yield {
            prompt: `Simplifica $${joinTerms([
              { c: a, body: "x^{2}" },
              { c: b, body: "x" },
              { c: c2, body: "x^{2}" },
              { c: d, body: "" },
            ])}$.`,
            correct: {
              latex: joinTerms([
                { c: sumSquares, body: "x^{2}" },
                { c: b, body: "x" },
                { c: d, body: "" },
              ]),
              f: (x) => sumSquares * x * x + b * x + d,
            },
            distractors: [
              {
                latex: joinTerms([
                  { c: a * c2, body: "x^{2}" },
                  { c: b, body: "x" },
                  { c: d, body: "" },
                ]),
                f: (x) => a * c2 * x * x + b * x + d,
              },
              {
                latex: joinTerms([
                  { c: sumSquares, body: "x^{2}" },
                  { c: b, body: "x" },
                  { c: -d, body: "" },
                ]),
                f: (x) => sumSquares * x * x + b * x - d,
              },
              {
                latex: joinTerms([
                  { c: sumSquares, body: "x^{2}" },
                  { c: b + d, body: "x" },
                ]),
                f: (x) => sumSquares * x * x + (b + d) * x,
              },
            ],
            explanation:
              `Agrupamos los términos semejantes: ` +
              `$a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. ` +
              `Con $a=${a}$, $b=${b}$, $c=${c2}$ y $d=${d}$: ` +
              `$${quadratic(sumSquares, b, d)}$.`,
          };
        }
      }
    }
  }
}

function* genDistributivaPositiva() {
  for (let a = 2; a <= 7; a += 1) {
    for (let b = 2; b <= 7; b += 1) {
      for (let c = -9; c <= 9; c += 1) {
        if (c === 0) continue;

        yield {
          prompt: `Simplifica $${a}(${linear(b, c)})$.`,
          correct: {
            latex: joinTerms([
              { c: a * b, body: "x" },
              { c: a * c, body: "" },
            ]),
            f: (x) => a * b * x + a * c,
          },
          distractors: [
            {
              latex: joinTerms([
                { c: a * b, body: "x" },
                { c, body: "" },
              ]),
              f: (x) => a * b * x + c,
            },
            {
              latex: joinTerms([
                { c: a + b, body: "x" },
                { c: a * c, body: "" },
              ]),
              f: (x) => (a + b) * x + a * c,
            },
            {
              latex: joinTerms([
                { c: a * b, body: "x" },
                { c: -a * c, body: "" },
              ]),
              f: (x) => a * b * x - a * c,
            },
          ],
          explanation:
            `Aplicamos la propiedad distributiva: ` +
            `$${a} \\cdot ${b}x + ${a} \\cdot (${c}) = ` +
            `${a * b}x ${a * c < 0 ? "-" : "+"} ${Math.abs(a * c)}$.`,
        };
      }
    }
  }
}

function* genDistributivaNegativa() {
  for (let a = 2; a <= 7; a += 1) {
    for (let b = 2; b <= 7; b += 1) {
      for (let c = 1; c <= 9; c += 1) {
        yield {
          prompt: `Simplifica $-${a}(${linear(b, -c)})$.`,
          correct: {
            latex: joinTerms([
              { c: -a * b, body: "x" },
              { c: a * c, body: "" },
            ]),
            f: (x) => -a * b * x + a * c,
          },
          distractors: [
            {
              latex: joinTerms([
                { c: -a * b, body: "x" },
                { c: -a * c, body: "" },
              ]),
              f: (x) => -a * b * x - a * c,
            },
            {
              latex: joinTerms([
                { c: -a * b, body: "x" },
                { c, body: "" },
              ]),
              f: (x) => -a * b * x + c,
            },
            {
              latex: joinTerms([
                { c: -(a + b), body: "x" },
                { c: a * c, body: "" },
              ]),
              f: (x) => -(a + b) * x + a * c,
            },
          ],
          explanation:
            `Distribuimos el signo negativo y el factor $${a}$: ` +
            `$-${a}(${b}x - ${c}) = -${a * b}x + ${a * c}$. ` +
            `Hay que cambiar el signo del segundo término porque ` +
            `$-${a} \\cdot (-${c}) = +${a * c}$.`,
        };
      }
    }
  }
}

function* genSumaPolinomios() {
  for (let f = -9; f <= 9; f += 1) {
    for (let c = -9; c <= 9; c += 1) {
      for (let e = -5; e <= 5; e += 1) {
        for (let b = -5; b <= 5; b += 1) {
          for (let a = 1; a <= 5; a += 1) {
            for (let d = 1; d <= 5; d += 1) {
              if (b === 0 || e === 0 || c === 0 || f === 0) continue;
              if (a === d && b === e && c === f) continue;

              yield {
                prompt: `Simplifica $(${quadratic(a, b, c)}) + (${quadratic(
                  d,
                  e,
                  f,
                )})$.`,
                correct: {
                  latex: quadratic(a + d, b + e, c + f),
                  f: (x) => (a + d) * x * x + (b + e) * x + (c + f),
                },
                distractors: [
                  {
                    latex: quadratic(a + d, b + e, c - f),
                    f: (x) => (a + d) * x * x + (b + e) * x + (c - f),
                  },
                  {
                    latex: quadratic(a + d, b + e, c),
                    f: (x) => (a + d) * x * x + (b + e) * x + c,
                  },
                  {
                    latex: quadratic(a + d, b * e, c + f),
                    f: (x) => (a + d) * x * x + b * e * x + (c + f),
                  },
                ],
                explanation:
                  `Sumamos los coeficientes de los términos semejantes. ` +
                  `El coeficiente de $x^{2}$ es $${a}+${d}=${a + d}$; ` +
                  `el de $x$ es $${b} + ${signed(e)}=${b + e}$; ` +
                  `y el término constante es $${c} + ${signed(f)}=${c + f}$. ` +
                  `Resultado: $${quadratic(a + d, b + e, c + f)}$.`,
              };
            }
          }
        }
      }
    }
  }
}

function* genRestaPolinomios() {
  for (let f = -9; f <= 9; f += 1) {
    for (let c = -9; c <= 9; c += 1) {
      for (let e = -5; e <= 5; e += 1) {
        for (let b = -5; b <= 5; b += 1) {
          for (let a = 1; a <= 5; a += 1) {
            for (let d = 1; d <= 5; d += 1) {
              if (b === 0 || e === 0 || c === 0 || f === 0) continue;
              if (a === d && b === e && c === f) continue;

              yield {
                prompt: `Simplifica $(${quadratic(a, b, c)}) - (${quadratic(
                  d,
                  e,
                  f,
                )})$.`,
                correct: {
                  latex: quadratic(a - d, b - e, c - f),
                  f: (x) => (a - d) * x * x + (b - e) * x + (c - f),
                },
                distractors: [
                  {
                    latex: quadratic(a - d, b + e, c + f),
                    f: (x) => (a - d) * x * x + (b + e) * x + (c + f),
                  },
                  {
                    latex: quadratic(a - d, b - e, c + f),
                    f: (x) => (a - d) * x * x + (b - e) * x + (c + f),
                  },
                  {
                    latex: quadratic(a + d, b + e, c + f),
                    f: (x) => (a + d) * x * x + (b + e) * x + (c + f),
                  },
                ],
                explanation:
                  `Restamos cambiando el signo de cada término del segundo ` +
                  `paréntesis. El coeficiente de $x^{2}$ es ` +
                  `$${a}-${d}=${a - d}$; el de $x$ es ` +
                  `$${b} - ${signed(e)}=${b - e}$; y el término constante es ` +
                  `$${c} - ${signed(f)}=${c - f}$. ` +
                  `Resultado: $${quadratic(a - d, b - e, c - f)}$.`,
              };
            }
          }
        }
      }
    }
  }
}

function* genMonomios() {
  for (let m = 1; m <= 5; m += 1) {
    for (let n = 1; n <= 5; n += 1) {
      for (let a = 2; a <= 6; a += 1) {
        for (let b = 2; b <= 6; b += 1) {
          if (m * n === m + n) continue;

          yield {
            prompt: `Simplifica $(${a}${powerX(m)})(${b}${powerX(n)})$.`,
            correct: {
              latex: `${a * b}x^{${m + n}}`,
              f: (x) => a * b * Math.pow(x, m + n),
            },
            distractors: [
              {
                latex: `${a + b}x^{${m + n}}`,
                f: (x) => (a + b) * Math.pow(x, m + n),
              },
              {
                latex: `${a * b}x^{${m * n}}`,
                f: (x) => a * b * Math.pow(x, m * n),
              },
              {
                latex: `-${a * b}x^{${m + n}}`,
                f: (x) => -a * b * Math.pow(x, m + n),
              },
            ],
            explanation:
              `Multiplicamos los coeficientes y sumamos los exponentes: ` +
              `$${a} \\cdot ${b} = ${a * b}$ y ` +
              `$${powerX(m)} \\cdot ${powerX(n)} = ` +
              `x^{${m}+${n}} = ${powerX(m + n)}$. ` +
              `Resultado: $${a * b}${powerX(m + n)}$.`,
          };
        }
      }
    }
  }
}

function* genBinomiosMonicos() {
  for (let a = -9; a <= 9; a += 1) {
    for (let b = -9; b <= 9; b += 1) {
      if (a === 0 || b === 0 || a === b) continue;

      const sum = a + b;
      const product = a * b;

      yield {
        prompt: `Simplifica $(${linear(1, a)})(${linear(1, b)})$.`,
        correct: {
          latex: quadratic(1, sum, product),
          f: (x) => x * x + sum * x + product,
        },
        distractors: [
          {
            latex: quadratic(1, product, sum),
            f: (x) => x * x + product * x + sum,
          },
          {
            latex: quadratic(1, sum, -product),
            f: (x) => x * x + sum * x - product,
          },
          {
            latex: quadratic(1, a - b, product),
            f: (x) => x * x + (a - b) * x + product,
          },
        ],
        explanation:
          `Aplicamos la propiedad distributiva: ` +
          `$(x ${a < 0 ? "-" : "+"} ${Math.abs(a)})(x ${b < 0 ? "-" : "+"} ` +
          `${Math.abs(b)}) = x^{2} + (${a} ${b < 0 ? "-" : "+"} ` +
          `${Math.abs(b)})x + (${a})(${b}) = ` +
          `${quadratic(1, sum, product)}$.`,
      };
    }
  }
}

function* genBinomiosConCoeficiente() {
  for (let a = 2; a <= 5; a += 1) {
    for (let b = 2; b <= 5; b += 1) {
      for (let c = 2; c <= 5; c += 1) {
        for (let d = 2; d <= 5; d += 1) {
          yield {
            prompt: `Simplifica $(${linear(a, b)})(${linear(c, d)})$.`,
            correct: {
              latex: quadratic(a * c, a * d + b * c, b * d),
              f: (x) => a * c * x * x + (a * d + b * c) * x + b * d,
            },
            distractors: [
              {
                latex: quadratic(a * c, a * d + b * c, -b * d),
                f: (x) => a * c * x * x + (a * d + b * c) * x - b * d,
              },
              {
                latex: quadratic(a * c, a + b + c + d, b * d),
                f: (x) => a * c * x * x + (a + b + c + d) * x + b * d,
              },
              {
                latex: quadratic(a * c, b * d, a * d + b * c),
                f: (x) => a * c * x * x + b * d * x + (a * d + b * c),
              },
            ],
            explanation:
              `Multiplicamos cada término del primer binomio por cada ` +
              `término del segundo: $(${a}x)(${c}x) = ${a * c}x^{2}$, ` +
              `$(${a}x)(${d}) + (${b})(${c}x) = ` +
              `(${a * d + b * c})x$ y ` +
              `$(${b})(${d}) = ${b * d}$. Resultado: ` +
              `$${quadratic(a * c, a * d + b * c, b * d)}$.`,
          };
        }
      }
    }
  }
}

function moduloExpresiones() {
  return [
    ...fillChoices(genCombinarLineal(), 10),
    ...fillChoices(genCombinarCuadratica(), 10),
    ...fillChoices(genDistributivaPositiva(), 10),
    ...fillChoices(genDistributivaNegativa(), 10),
    ...fillChoices(genSumaPolinomios(), 10),
    ...fillChoices(genRestaPolinomios(), 10),
    ...fillChoices(genMonomios(), 20),
    ...fillChoices(genBinomiosMonicos(), 10),
    ...fillChoices(genBinomiosConCoeficiente(), 10),
  ];
}

// ---------------------------------------------------------------------------
// Módulo 2 · Evaluación de expresiones algebraicas
// ---------------------------------------------------------------------------
function verifyNumeric(exercise) {
  const value = exercise.f(exercise.k);

  if (!Number.isFinite(value)) {
    throw new Error(`Valor no finito: ${exercise.prompt}`);
  }

  if (Math.abs(value - exercise.exact) > 1e-6) {
    throw new Error(
      `Verificación fallida en "${exercise.prompt}": ` +
        `se esperaba ${exercise.exact} y se obtuvo ${value}.`,
    );
  }
}

function makeNumeric({ prompt, answer, explanation, k, f }) {
  const exact = numQ(answer);

  return {
    prompt,
    answer,
    answerSql: sqlNumber(answer),
    toleranceSql: sqlTolerance(answer),
    exact,
    explanation,
    k,
    f,
  };
}

function fillNumeric(generator, count) {
  const pool = [];
  const prompts = new Set();

  for (const candidate of generator) {
    if (prompts.has(candidate.prompt)) continue;

    prompts.add(candidate.prompt);
    pool.push(candidate);
  }

  if (pool.length < count) {
    throw new Error(
      `Solo se generaron ${pool.length} de ${count} evaluaciones.`,
    );
  }

  const out = [];

  // Reparte las preguntas por todo el espacio de parámetros.
  for (let i = 0; i < count; i += 1) {
    const candidate = pool[Math.floor((i * pool.length) / count)];

    verifyNumeric(candidate);
    out.push(candidate);
  }

  return out;
}

function fmt(value) {
  return value < 0 ? `(${value})` : String(value);
}

function* genEvaluarLineal() {
  for (let a = 2; a <= 9; a += 1) {
    for (let b = -9; b <= 9; b += 1) {
      for (let k = -5; k <= 5; k += 1) {
        const value = a * k + b;

        yield makeNumeric({
          prompt: `Evalúa $${linear(a, b)}$ para $x = ${k}$.`,
          answer: Q(value),
          explanation:
            `Sustituimos $x = ${k}$: ` +
            `$${a}(${k}) ${b < 0 ? "-" : "+"} ${Math.abs(b)} = ` +
            `${value}$.`,
          k,
          f: (x) => a * x + b,
        });
      }
    }
  }
}

function* genEvaluarCuadratica() {
  for (let a = 1; a <= 5; a += 1) {
    for (let b = -9; b <= 9; b += 1) {
      for (let c = -9; c <= 9; c += 1) {
        for (let k = -4; k <= 4; k += 1) {
          const value = a * k * k + b * k + c;

          yield makeNumeric({
            prompt: `Evalúa $${quadratic(a, b, c)}$ para $x = ${k}$.`,
            answer: Q(value),
            explanation:
              `Sustituimos $x = ${k}$: ` +
              `$${a}(${k})^{2} ${b < 0 ? "-" : "+"} ` +
              `${Math.abs(b)}(${k}) ${c < 0 ? "-" : "+"} ` +
              `${Math.abs(c)} = ${value}$.`,
            k,
            f: (x) => a * x * x + b * x + c,
          });
        }
      }
    }
  }
}

function* genEvaluarDosVariables() {
  for (let yv = -3; yv <= 3; yv += 1) {
    for (let xv = -3; xv <= 3; xv += 1) {
      for (let c = -5; c <= 5; c += 1) {
        for (let b = -5; b <= 5; b += 1) {
          if (b === 0 && c === 0) continue;

          for (let a = 2; a <= 5; a += 1) {
            const value = a * xv * xv + b * xv * yv + c * yv * yv;

            yield makeNumeric({
              prompt:
                `Evalúa $${joinTerms([
                  { c: a, body: "x^{2}" },
                  { c: b, body: "xy" },
                  { c: c, body: "y^{2}" },
                ])}$ para $x = ${xv}$ y $y = ${yv}$.`,
              answer: Q(value),
              explanation:
                `Sustituimos $x = ${xv}$ y $y = ${yv}$: ` +
                `$${a}(${xv})^{2} ${b < 0 ? "-" : "+"} ` +
                `${Math.abs(b)}(${xv})(${yv}) ${c < 0 ? "-" : "+"} ` +
                `${Math.abs(c)}(${yv})^{2} = ${value}$.`,
              k: xv,
              f: (x) => a * x * x + b * x * yv + c * yv * yv,
            });
          }
        }
      }
    }
  }
}

function* genEvaluarDistributiva() {
  for (let a = 2; a <= 5; a += 1) {
    for (let c = 2; c <= 5; c += 1) {
      for (let b = 1; b <= 6; b += 1) {
        for (let d = 1; d <= 6; d += 1) {
          for (let k = -3; k <= 3; k += 1) {
            if (a === c) continue;

            const value = a * (k + b) - c * (k - d);

            yield makeNumeric({
              prompt:
                `Evalúa $${a}(x + ${b}) - ${c}(x - ${d})$ ` +
                `para $x = ${k}$.`,
              answer: Q(value),
              explanation:
                `Sustituimos $x = ${k}$ y resolvemos: ` +
                `$${a}(${k} + ${b}) - ${c}(${k} - ${d}) = ` +
                `${a}(${k + b}) - ${c}(${k - d}) = ` +
                `${a * (k + b)} - ${c * (k - d)} = ${value}$.`,
              k,
              f: (x) => a * (x + b) - c * (x - d),
            });
          }
        }
      }
    }
  }
}

function* genEvaluarProductoMonico() {
  for (let a = 1; a <= 9; a += 1) {
    for (let b = 1; b <= 9; b += 1) {
      for (let k = -4; k <= 4; k += 1) {
        const value = (k + a) * (k - b);

        yield makeNumeric({
          prompt: `Evalúa $(${linear(1, a)})(${linear(1, -b)})$ para $x = ${k}$.`,
          answer: Q(value),
          explanation:
            `Sustituimos $x = ${k}$: ` +
            `$(${k} + ${a})(${k} - ${b}) = ` +
            `${k + a} \\cdot ${k - b} = ${value}$.`,
          k,
          f: (x) => (x + a) * (x - b),
        });
      }
    }
  }
}

function* genEvaluarProductoCoeficientes() {
  for (let a = 2; a <= 5; a += 1) {
    for (let b = 2; b <= 5; b += 1) {
      for (let c = 2; c <= 5; c += 1) {
        for (let d = 2; d <= 5; d += 1) {
          for (let k = -3; k <= 3; k += 1) {
            const value = (a * k + b) * (c * k + d);

            yield makeNumeric({
              prompt:
                `Evalúa $(${linear(a, b)})(${linear(c, d)})$ ` +
                `para $x = ${k}$.`,
              answer: Q(value),
              explanation:
                `Sustituimos $x = ${k}$: ` +
                `$(${a}(${k}) + ${b})(${c}(${k}) + ${d}) = ` +
                `${a * k + b} \\cdot ${c * k + d} = ${value}$.`,
              k,
              f: (x) => (a * x + b) * (c * x + d),
            });
          }
        }
      }
    }
  }
}

function* genEvaluarRacional() {
  for (let a = 2; a <= 5; a += 1) {
    for (let b = -5; b <= 5; b += 1) {
      for (let c = 2; c <= 5; c += 1) {
        for (let d = -5; d <= 5; d += 1) {
          for (let k = -4; k <= 4; k += 1) {
            const numerator = a * k + b;
            const denominator = c * k + d;

            if (denominator === 0 || a * d === b * c) continue;

            yield makeNumeric({
              prompt:
                `Evalúa $\\frac{${linear(a, b)}}{${linear(c, d)}}$ ` +
                `para $x = ${k}$.`,
              answer: Q(numerator, denominator),
              explanation:
                `Sustituimos $x = ${k}$: ` +
                `$\\frac{${a}(${k}) ${b < 0 ? "-" : "+"} ${Math.abs(b)}}` +
                `{${c}(${k}) ${d < 0 ? "-" : "+"} ${Math.abs(d)}} = ` +
                `\\frac{${numerator}}{${denominator}} = ` +
                `${answerLatex(Q(numerator, denominator))}$.`,
              k,
              f: (x) => (a * x + b) / (c * x + d),
            });
          }
        }
      }
    }
  }
}

function moduloEvaluacion() {
  return [
    ...fillNumeric(genEvaluarLineal(), 15),
    ...fillNumeric(genEvaluarCuadratica(), 15),
    ...fillNumeric(genEvaluarDosVariables(), 15),
    ...fillNumeric(genEvaluarDistributiva(), 15),
    ...fillNumeric(genEvaluarProductoMonico(), 10),
    ...fillNumeric(genEvaluarProductoCoeficientes(), 10),
    ...fillNumeric(genEvaluarRacional(), 20),
  ];
}

// ---------------------------------------------------------------------------
// Generación del SQL
// ---------------------------------------------------------------------------
function renderSeed({ title, slug, description, orderIndex, moduleNote, kind, exercises }) {
  const tuples = exercises
    .map((exercise, index) => {
      const order = index + 1;

      if (kind === "multiple_choice") {
        const options = exercise.options
          .map((option) => `'${escapeSql(option)}'`)
          .join(", ");

        return `    (
      '${escapeSql(exercise.prompt)}',
      'multiple_choice',
      jsonb_build_array(${options}),
      ${exercise.correctOption},
      null::numeric,
      0.000001::numeric,
      '${escapeSql(exercise.explanation)}',
      ${order}
    )`;
      }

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
${tuples}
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
  const expresiones = moduloExpresiones();
  const evaluacion = moduloEvaluacion();

  if (expresiones.length !== 100) {
    throw new Error(
      `El módulo de expresiones tiene ${expresiones.length} ejercicios.`,
    );
  }

  if (evaluacion.length !== 100) {
    throw new Error(
      `El módulo de evaluación tiene ${evaluacion.length} ejercicios.`,
    );
  }

  const seeds = [
    {
      file: "seed-expresiones-algebraicas-100.sql",
      title: "Expresiones algebraicas · 100 ejercicios",
      slug: "expresiones-algebraicas-100",
      description:
        "100 ejercicios de opción múltiple para simplificar expresiones algebraicas: términos semejantes, propiedad distributiva, suma y resta de polinomios, multiplicación de monomios y producto de binomios.",
      orderIndex: 13,
      kind: "multiple_choice",
      moduleNote:
        "100 ejercicios de opción múltiple. Cada pregunta tiene una sola opción correcta y las tres restantes recogen errores frecuentes (signos, coeficientes o exponentes). El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).",
      exercises: expresiones,
    },
    {
      file: "seed-evaluacion-expresiones-algebraicas-100.sql",
      title: "Evaluación de expresiones algebraicas · 100 ejercicios",
      slug: "evaluacion-expresiones-algebraicas-100",
      description:
        "100 ejercicios con respuesta numérica para evaluar expresiones algebraicas: lineales, cuadráticas, con dos variables, distributivas, productos de binomios y expresiones racionales.",
      orderIndex: 14,
      kind: "numeric",
      moduleNote:
        "100 evaluaciones con respuesta numérica. Se sustituyen valores enteros (también negativos) en expresiones lineales, cuadráticas, de dos variables, distributivas, productos de binomios y cocientes. El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).",
      exercises: evaluacion,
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

  console.log("Seeds de álgebra:");
  for (const result of results) {
    console.log(
      `  ${result.file} · ${result.exercises} ejercicios · ` +
        `${(result.bytes / 1024).toFixed(1)} KB`,
    );
  }
  console.log("Todas las respuestas fueron verificadas.");
}

if (require.main === module) {
  main();
}

module.exports = {
  moduloExpresiones,
  moduloEvaluacion,
};

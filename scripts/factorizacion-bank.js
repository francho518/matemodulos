"use strict";

const fs = require("fs");
const path = require("path");

const BANK_PATH = path.join(
  __dirname,
  "..",
  "supabase",
  "seed-factorizacion-100.sql",
);

function extractValuesBlock(sql) {
  const startMarker = /from\s*\(\s*values/i;
  const startMatch = startMarker.exec(sql);

  if (!startMatch) {
    throw new Error("No se encontró el bloque VALUES de Factorización.");
  }

  const start = startMatch.index + startMatch[0].length;
  const endMarker = /\n\)\s*as\s+v\s*\(/i;
  const tail = sql.slice(start);
  const endMatch = endMarker.exec(tail);

  if (!endMatch) {
    throw new Error("No se encontró el cierre del bloque VALUES.");
  }

  return tail.slice(0, endMatch.index);
}

function extractTuples(block) {
  const tuples = [];
  let current = "";
  let depth = 0;
  let inString = false;

  for (let i = 0; i < block.length; i += 1) {
    const char = block[i];

    if (inString) {
      current += char;

      if (char === "'") {
        if (block[i + 1] === "'") {
          current += block[i + 1];
          i += 1;
        } else {
          inString = false;
        }
      }

      continue;
    }

    if (char === "'") {
      inString = true;
      current += char;
      continue;
    }

    if (char === "(") {
      depth += 1;

      if (depth === 1) {
        current = "(";
      } else {
        current += char;
      }

      continue;
    }

    if (char === ")") {
      depth -= 1;
      current += char;

      if (depth === 0) {
        tuples.push(current);
        current = "";
      }

      continue;
    }

    if (depth > 0) current += char;
  }

  return tuples;
}

function splitFields(tuple) {
  const inner = tuple.slice(1, -1);
  const fields = [];
  let current = "";
  let depth = 0;
  let inString = false;

  for (let i = 0; i < inner.length; i += 1) {
    const char = inner[i];

    if (inString) {
      current += char;

      if (char === "'") {
        if (inner[i + 1] === "'") {
          current += inner[i + 1];
          i += 1;
        } else {
          inString = false;
        }
      }

      continue;
    }

    if (char === "'") {
      inString = true;
      current += char;
      continue;
    }

    if (char === "(") {
      depth += 1;
      current += char;
      continue;
    }

    if (char === ")") {
      depth -= 1;
      current += char;
      continue;
    }

    if (char === "," && depth === 0) {
      fields.push(current.trim());
      current = "";
      continue;
    }

    current += char;
  }

  if (current.trim()) fields.push(current.trim());

  return fields;
}

function parseField(field) {
  const value = field.trim();

  if (/^null::/i.test(value) || value.toLowerCase() === "null") return null;

  if (value.startsWith("'") && value.endsWith("'")) {
    return value.slice(1, -1).replace(/''/g, "'");
  }

  const numeric = value.match(/^(-?\d+(?:\.\d+)?)::numeric$/i);
  if (numeric) return Number(numeric[1]);

  if (/^-?\d+$/.test(value)) return Number(value);

  return value;
}

function loadFactorizacionBank() {
  const sql = fs.readFileSync(BANK_PATH, "utf8");
  const block = extractValuesBlock(sql);
  const tuples = extractTuples(block);

  const exercises = tuples.map((tuple, index) => {
    const fields = splitFields(tuple);

    if (fields.length !== 8) {
      throw new Error(
        `El ejercicio ${index + 1} tiene ${fields.length} campos en lugar de 8.`,
      );
    }

    return {
      prompt: parseField(fields[0]),
      type: parseField(fields[1]),
      options: parseField(fields[2]),
      correct_option: parseField(fields[3]),
      answer: parseField(fields[4]),
      tolerance: parseField(fields[5]),
      explanation: parseField(fields[6]),
      order: parseField(fields[7]),
      section: null,
    };
  });

  // Asigna a cada ejercicio el comentario de sección que lo precede.
  const lines = sql.split(/\r?\n/);
  let currentSection = "Sin sección";
  let insideExercises = false;
  const sectionByOrder = new Map();

  for (const line of lines) {
    // El bloque puede abrirse como `from (` con `values` en la línea
    // siguiente, o como `from (values` en una sola línea.
    if (/^\s*from\s*\(\s*$/.test(line) || /from\s*\(\s*values/i.test(line)) {
      insideExercises = true;
      continue;
    }

    if (insideExercises && /\)\s*as\s+v\s*\(/i.test(line)) {
      break;
    }

    if (!insideExercises) continue;

    const comment = line.match(/^\s*--\s+(.+?)\s*$/);
    if (comment) {
      currentSection = comment[1];
      continue;
    }

    const order = line.match(/^\s+(\d+)\s*$/);
    if (order) {
      sectionByOrder.set(Number(order[1]), currentSection);
    }
  }

  for (const exercise of exercises) {
    exercise.section = sectionByOrder.get(exercise.order) ?? "Sin sección";
  }

  return exercises.sort((a, b) => a.order - b.order);
}

module.exports = {
  loadFactorizacionBank,
  extractValuesBlock,
  extractTuples,
  splitFields,
  parseField,
};

if (require.main === module) {
  const exercises = loadFactorizacionBank();
  const sections = new Map();

  for (const exercise of exercises) {
    if (!sections.has(exercise.section)) sections.set(exercise.section, []);
    sections.get(exercise.section).push(exercise);
  }

  console.log(`Ejercicios: ${exercises.length}`);
  for (const [section, list] of sections) {
    console.log(`\n${section} (${list.length})`);
    for (const exercise of list) {
      console.log(
        `  ${exercise.order}. [${exercise.answer}] ${exercise.prompt}`,
      );
    }
  }
}

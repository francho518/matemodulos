"use strict";

/**
 * Genera la evaluación imprimible en Word, en cuatro versiones (A–D),
 * cada una con su solucionario.
 *
 * Los cinco ítems de Factorización de cada versión se toman del banco
 * `factorizacion-100`. Los ítems de Trigonometría y de Funciones
 * trigonométricas se reutilizan de la evaluación PDF para que ambos
 * formatos mantengan el mismo contenido.
 *
 * Salidas (8 archivos):
 *   public/docs/evaluacion-word/evaluacion-45-minutos-version-A.docx
 *   public/docs/evaluacion-word/evaluacion-45-minutos-version-A-solucionario.docx
 *   ... y las versiones B, C y D.
 *
 * Uso:
 *   node scripts/generar-evaluacion-word.js
 */

const fs = require("fs");
const path = require("path");
const {
  AlignmentType,
  BorderStyle,
  Document,
  Footer,
  Header,
  HeightRule,
  ImageRun,
  LineRuleType,
  PageNumber,
  Packer,
  Paragraph,
  ShadingType,
  Tab,
  Table,
  TableCell,
  TableRow,
  TabStopType,
  TextRun,
  VerticalAlign,
  WidthType,
} = require("docx");

const { ITEMS, INSTRUCTIONS } = require("./generar-evaluacion");
const { loadFactorizacionBank } = require("./factorizacion-bank");
const { latexToText } = require("./latex-to-text");

const ROOT = path.join(__dirname, "..");
const LOGO_PATH = path.join(ROOT, "public", "images", "crisfe-logo.png");
const OUTPUT_DIR = path.join(ROOT, "public", "docs", "evaluacion-word");

// A4 en twips (1/1440 de pulgada).
const PAGE_WIDTH = 11906;
const PAGE_HEIGHT = 16838;
const MARGIN = 1020;
const CONTENT = PAGE_WIDTH - MARGIN * 2;
const BADGE = 560;
const INNER = CONTENT - BADGE - 190;

const FONT = "Calibri";

const COLOR = {
  navy: "14234A",
  teal: "0B6F68",
  text: "212933",
  gray: "5C6675",
  light: "C7D1DB",
  pale: "F1F4F8",
  paleTeal: "E8F6F4",
  white: "FFFFFF",
  amber: "9E610F",
};

const NONE = { style: BorderStyle.NONE, size: 0, color: "auto" };
const NO_BORDERS = {
  top: NONE,
  bottom: NONE,
  left: NONE,
  right: NONE,
  insideHorizontal: NONE,
  insideVertical: NONE,
};
const CELL_NO_BORDERS = { top: NONE, bottom: NONE, left: NONE, right: NONE };

// ---------------------------------------------------------------------------
// Selección de ejercicios de Factorización · 100 ejercicios
// ---------------------------------------------------------------------------
// Cada versión combina cinco casos distintos del banco. En total se usan
// 20 ejercicios diferentes entre las cuatro versiones.
const VERSIONS = [
  { id: "A", orders: [10, 17, 31, 63, 74] },
  { id: "B", orders: [9, 22, 57, 68, 88] },
  { id: "C", orders: [11, 25, 40, 67, 79] },
  { id: "D", orders: [6, 20, 58, 70, 85] },
];

const CASO = {
  "Factor común: máximo común divisor de los coeficientes": "factor común",
  "Diferencia de cuadrados": "diferencia de cuadrados",
  "Trinomios de la forma x² + bx + c": "trinomio de la forma x² + bx + c",
  "Trinomios cuadrados perfectos": "trinomio cuadrado perfecto",
  "Suma y diferencia de cubos": "suma o diferencia de cubos",
  "Factorización por agrupación": "factorización por agrupación",
  "Aplicaciones y factorizaciones mixtas": "aplicación de la factorización",
};

// ---------------------------------------------------------------------------
// Utilidades de texto
// ---------------------------------------------------------------------------
function run(text, options = {}) {
  return new TextRun({
    text,
    font: FONT,
    size: 20,
    color: COLOR.text,
    ...options,
  });
}

function paragraph(text, options = {}) {
  return new Paragraph({
    children: [run(text, options.run)],
    ...options.paragraph,
  });
}

function spacer(height = 120) {
  return new Paragraph({
    spacing: { before: 0, after: 0, line: height, lineRule: LineRuleType.EXACT },
    children: [run("", { size: 2 })],
  });
}

function rule(color = COLOR.light, size = 6, space = 1) {
  return new Paragraph({
    spacing: { before: 0, after: 0 },
    border: {
      bottom: { style: BorderStyle.SINGLE, size, color, space },
    },
    children: [run("", { size: 2 })],
  });
}

function formatAnswer(value) {
  return String(value).replace(".", ",").replace(/-/g, "−");
}

// ---------------------------------------------------------------------------
// Elementos de página
// ---------------------------------------------------------------------------
function logoPixels(heightPt) {
  const height = Math.round((heightPt * 96) / 72);
  const width = Math.round(height * (185 / 52));

  return { width, height };
}

function coverHeader(versionLabel, isKey) {
  const { width, height } = logoPixels(27);
  const logo = fs.readFileSync(LOGO_PATH);

  return new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: [5200, CONTENT - 5200],
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        children: [
          new TableCell({
            width: { size: 5200, type: WidthType.DXA },
            borders: CELL_NO_BORDERS,
            children: [
              new Paragraph({
                spacing: { before: 0, after: 0 },
                children: [
                  new ImageRun({
                    type: "png",
                    data: logo,
                    transformation: { width, height },
                  }),
                ],
              }),
            ],
          }),
          new TableCell({
            width: { size: CONTENT - 5200, type: WidthType.DXA },
            borders: CELL_NO_BORDERS,
            verticalAlign: VerticalAlign.CENTER,
            children: [
              new Paragraph({
                alignment: AlignmentType.RIGHT,
                spacing: { before: 0, after: 20 },
                children: [
                  run(
                    isKey
                      ? "SOLUCIONARIO · USO DEL DOCENTE"
                      : "EVALUACIÓN DE MATEMÁTICA",
                    { size: 16, bold: true, color: COLOR.navy },
                  ),
                ],
              }),
              new Paragraph({
                alignment: AlignmentType.RIGHT,
                spacing: { before: 0, after: 0 },
                children: [
                  run(`45 minutos · 100 puntos · Versión ${versionLabel}`, {
                    size: 16,
                    color: COLOR.gray,
                  }),
                ],
              }),
            ],
          }),
        ],
      }),
    ],
  });
}

function studentFields() {
  const widths = [1250, 2400, 900, 1700, 1200, 1300, 1116];
  const label = (text) =>
    new TableCell({
      width: { size: widths[0], type: WidthType.DXA },
      borders: CELL_NO_BORDERS,
      margins: { top: 40, bottom: 40, left: 0, right: 80 },
      children: [
        new Paragraph({
          spacing: { before: 0, after: 0 },
          children: [run(text, { size: 18, bold: true })],
        }),
      ],
    });

  const value = (width, span) =>
    new TableCell({
      width: { size: width, type: WidthType.DXA },
      columnSpan: span,
      borders: {
        ...CELL_NO_BORDERS,
        bottom: {
          style: BorderStyle.SINGLE,
          size: 6,
          color: COLOR.light,
        },
      },
      children: [new Paragraph({ spacing: { before: 0, after: 0 }, children: [run("")] })],
    });

  const smallLabel = (text, width) =>
    new TableCell({
      width: { size: width, type: WidthType.DXA },
      borders: CELL_NO_BORDERS,
      margins: { top: 40, bottom: 40, left: 0, right: 80 },
      children: [
        new Paragraph({
          spacing: { before: 0, after: 0 },
          children: [run(text, { size: 18, bold: true })],
        }),
      ],
    });

  return new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: widths,
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        children: [
          label("Nombre:"),
          value(CONTENT - widths[0], 6),
        ],
      }),
      new TableRow({
        children: [
          smallLabel("Grupo:", widths[0]),
          value(widths[1]),
          smallLabel("Fecha:", widths[2]),
          value(widths[3]),
          smallLabel("Puntaje:", widths[4]),
          value(widths[5]),
          new TableCell({
            width: { size: widths[6], type: WidthType.DXA },
            borders: CELL_NO_BORDERS,
            margins: { top: 40, bottom: 40, left: 80, right: 0 },
            children: [
              new Paragraph({
                alignment: AlignmentType.RIGHT,
                spacing: { before: 0, after: 0 },
                children: [run("/ 100", { size: 17, color: COLOR.gray })],
              }),
            ],
          }),
        ],
      }),
    ],
  });
}

function instructionBox() {
  const bullets = INSTRUCTIONS.map(
    (instruction) =>
      new Paragraph({
        indent: { left: 260, hanging: 200 },
        spacing: { before: 0, after: 70, line: 248, lineRule: LineRuleType.AUTO },
        children: [
          run("•", { size: 18, bold: true, color: COLOR.teal }),
          run("  "),
          run(instruction, { size: 18 }),
        ],
      }),
  );

  return new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: [CONTENT],
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        cantSplit: true,
        children: [
          new TableCell({
            width: { size: CONTENT, type: WidthType.DXA },
            shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.pale },
            borders: {
              ...CELL_NO_BORDERS,
              left: { style: BorderStyle.SINGLE, size: 24, color: COLOR.teal },
            },
            margins: { top: 200, bottom: 200, left: 260, right: 240 },
            children: [
              new Paragraph({
                spacing: { before: 0, after: 120 },
                children: [
                  run("Instrucciones", { size: 21, bold: true, color: COLOR.navy }),
                ],
              }),
              ...bullets,
            ],
          }),
        ],
      }),
    ],
  });
}

function keyIntroBox() {
  const text =
    "Este archivo contiene las respuestas y los procedimientos de los 15 ítems. " +
    "Imprime el examen para los estudiantes y conserva este solucionario para la corrección. " +
    "Al final se incluyen los criterios de corrección y la distribución de puntos.";

  return new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: [CONTENT],
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        cantSplit: true,
        children: [
          new TableCell({
            width: { size: CONTENT, type: WidthType.DXA },
            shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.paleTeal },
            borders: {
              ...CELL_NO_BORDERS,
              left: { style: BorderStyle.SINGLE, size: 24, color: COLOR.teal },
            },
            margins: { top: 180, bottom: 180, left: 260, right: 240 },
            children: [
              new Paragraph({
                spacing: { before: 0, after: 100 },
                children: [
                  run("Cómo usar este documento", {
                    size: 21,
                    bold: true,
                    color: COLOR.navy,
                  }),
                ],
              }),
              new Paragraph({
                spacing: { before: 0, after: 0, line: 250, lineRule: LineRuleType.AUTO },
                children: [run(text, { size: 18 })],
              }),
            ],
          }),
        ],
      }),
    ],
  });
}

function cover(version, isKey, sections) {
  const parts = [];

  parts.push(coverHeader(version.id, isKey));
  parts.push(rule(COLOR.navy, 18, 6));
  parts.push(spacer(160));

  parts.push(
    new Paragraph({
      spacing: { before: 0, after: 60 },
      children: [
        run(
          isKey ? "Solucionario y criterios de corrección" : "Evaluación de Matemática",
          { size: isKey ? 42 : 48, bold: true, color: COLOR.navy },
        ),
      ],
    }),
  );

  parts.push(
    new Paragraph({
      spacing: { before: 0, after: 60 },
      children: [
        run(
          isKey
            ? "Respuestas y procedimientos · Evaluación de 45 minutos"
            : "Factorización · Trigonometría · Funciones trigonométricas",
          { size: 21, color: COLOR.gray },
        ),
      ],
    }),
  );

  parts.push(
    new Paragraph({
      spacing: { before: 0, after: 260 },
      children: [
        run(
          isKey
            ? `Versión ${version.id} · Documento del docente`
            : `Versión ${version.id} · 45 minutos · 100 puntos`,
          { size: 20, bold: true, color: COLOR.teal },
        ),
      ],
    }),
  );

  if (isKey) {
    parts.push(keyIntroBox());
    parts.push(spacer(200));
    parts.push(distributionSummary());
  } else {
    parts.push(studentFields());
    parts.push(spacer(200));
    parts.push(instructionBox());
    parts.push(spacer(120));
    parts.push(versionNote(version));
  }

  return parts;
}

function versionNote(version) {
  return new Paragraph({
    spacing: { before: 0, after: 0 },
    children: [
      run("Versión ", { size: 17, color: COLOR.gray }),
      run(version.id, { size: 17, bold: true, color: COLOR.navy }),
      run(
        " · Esta versión usa cinco ejercicios diferentes de Factorización. Resuelve en los espacios asignados.",
        { size: 17, color: COLOR.gray },
      ),
    ],
  });
}

// ---------------------------------------------------------------------------
// Secciones e ítems
// ---------------------------------------------------------------------------
function buildFactorItems(version, bank) {
  return version.orders.map((order) => {
    const exercise = bank.find((item) => item.order === order);

    if (!exercise) {
      throw new Error(`No existe el ejercicio ${order} en el banco de Factorización.`);
    }

    const caso = CASO[exercise.section] ?? "factorización";

    return {
      section: "I",
      points: 6,
      statement: latexToText(exercise.prompt),
      lines: 4,
      answer: formatAnswer(exercise.answer),
      steps: [
        `Se reconoce un caso de ${caso}.`,
        latexToText(exercise.explanation),
      ],
      bankOrder: order,
    };
  });
}

function buildSections(version, bank) {
  const factorItems = buildFactorItems(version, bank);
  const trigItems = ITEMS.filter((item) => item.section === "II");
  const funcionesItems = ITEMS.filter((item) => item.section === "III");

  return [
    {
      id: "I",
      title: "Factorización",
      points: 30,
      instructions:
        "Resuelve cada ejercicio del banco de Factorización. Muestra el procedimiento completo y escribe la respuesta final en el espacio asignado.",
      items: factorItems,
    },
    {
      id: "II",
      title: "Trigonometría",
      points: 30,
      instructions:
        "Resuelve cada situación con un triángulo rectángulo. Incluye el planteamiento y redondea longitudes a dos decimales y ángulos a un decimal.",
      items: trigItems,
    },
    {
      id: "III",
      title: "Funciones trigonométricas",
      points: 40,
      instructions:
        "Analiza cada función seno o coseno. Justifica tus respuestas con el procedimiento y completa la tabla cuando corresponda.",
      items: funcionesItems,
    },
  ];
}

function sectionHeader(section) {
  const cellWidth = CONTENT - 500;

  return new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: [CONTENT],
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        cantSplit: true,
        children: [
          new TableCell({
            width: { size: CONTENT, type: WidthType.DXA },
            shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.pale },
            borders: {
              ...CELL_NO_BORDERS,
              left: { style: BorderStyle.SINGLE, size: 36, color: COLOR.navy },
            },
            margins: { top: 150, bottom: 150, left: 260, right: 220 },
            children: [
              new Paragraph({
                tabStops: [{ type: TabStopType.RIGHT, position: cellWidth }],
                keepNext: true,
                spacing: { before: 0, after: 30 },
                children: [
                  run(`SECCIÓN ${section.id}`, {
                    size: 15,
                    bold: true,
                    color: COLOR.teal,
                  }),
                  new TextRun({ children: [new Tab()] }),
                  run(`${section.points} puntos`, {
                    size: 18,
                    bold: true,
                    color: COLOR.navy,
                  }),
                ],
              }),
              new Paragraph({
                keepNext: true,
                spacing: { before: 0, after: 0 },
                children: [
                  run(section.title, { size: 25, bold: true, color: COLOR.navy }),
                ],
              }),
            ],
          }),
        ],
      }),
    ],
  });
}

function sectionInstructions(section) {
  return new Paragraph({
    keepNext: true,
    spacing: { before: 110, after: 180, line: 250, lineRule: LineRuleType.AUTO },
    children: [run(section.instructions, { size: 18, color: COLOR.gray })],
  });
}

function badgeCell(item, number) {
  return new TableCell({
    width: { size: BADGE, type: WidthType.DXA },
    shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.navy },
    borders: CELL_NO_BORDERS,
    verticalAlign: VerticalAlign.CENTER,
    margins: { top: 70, bottom: 70, left: 0, right: 0 },
    children: [
      new Paragraph({
        alignment: AlignmentType.CENTER,
        spacing: { before: 0, after: 0 },
        children: [
          run(String(number), { size: 22, bold: true, color: COLOR.white }),
        ],
      }),
      new Paragraph({
        alignment: AlignmentType.CENTER,
        spacing: { before: 0, after: 0 },
        children: [
          run(`${item.points} pts`, { size: 14, color: COLOR.white }),
        ],
      }),
    ],
  });
}

function statementParagraph(item) {
  return new Paragraph({
    spacing: { before: 0, after: 100, line: 256, lineRule: LineRuleType.AUTO },
    children: [run(latexToText(item.statement), { size: 20 })],
  });
}

function formulaParagraph(item) {
  return new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 60, after: 120 },
    children: [run(item.formula, { size: 25, bold: true, color: COLOR.navy })],
  });
}

function partsParagraphs(item) {
  return item.parts.map(
    (part) =>
      new Paragraph({
        spacing: { before: 0, after: 80, line: 250, lineRule: LineRuleType.AUTO },
        indent: { left: 300 },
        children: [
          run(`${part.label} `, { size: 19, bold: true, color: COLOR.navy }),
          run(part.text, { size: 19 }),
        ],
      }),
  );
}

function miniTable(table) {
  const widths = table.widths.map((fraction) => Math.round(fraction * INNER));
  const headerRow = new TableRow({
    tableHeader: true,
    cantSplit: true,
    children: table.headers.map((header, index) =>
      new TableCell({
        width: { size: widths[index], type: WidthType.DXA },
        shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.pale },
        borders: {
          top: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          left: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          right: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
        },
        margins: { top: 70, bottom: 70, left: 60, right: 60 },
        children: [
          new Paragraph({
            alignment: AlignmentType.CENTER,
            spacing: { before: 0, after: 0 },
            children: [run(header, { size: 16, bold: true, color: COLOR.navy })],
          }),
        ],
      }),
    ),
  });

  const bodyRow = new TableRow({
    height: { value: 480, rule: HeightRule.ATLEAST },
    cantSplit: true,
    children: table.headers.map((_header, index) =>
      new TableCell({
        width: { size: widths[index], type: WidthType.DXA },
        borders: {
          top: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          left: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          right: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
        },
        children: [new Paragraph({ spacing: { before: 0, after: 0 }, children: [run("")] })],
      }),
    ),
  });

  return new Table({
    width: { size: INNER, type: WidthType.DXA },
    columnWidths: widths,
    borders: NO_BORDERS,
    rows: [headerRow, bodyRow],
  });
}

function answerLine(indent = 0) {
  return new Paragraph({
    indent: { left: indent },
    spacing: { before: 0, after: 0, line: 430, lineRule: LineRuleType.EXACT },
    border: {
      bottom: { style: BorderStyle.DOTTED, size: 6, color: COLOR.light, space: 1 },
    },
    children: [run("", { size: 2 })],
  });
}

function examItem(item, number) {
  const content = [statementParagraph(item)];

  if (item.formula) content.push(formulaParagraph(item));

  if (item.parts) content.push(...partsParagraphs(item));

  if (item.table) {
    content.push(
      new Paragraph({ spacing: { before: 60, after: 60 }, children: [run("")] }),
      miniTable(item.table),
      new Paragraph({ spacing: { before: 60, after: 60 }, children: [run("")] }),
    );
  }

  const table = new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: [BADGE, INNER],
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        cantSplit: true,
        children: [
          badgeCell(item, number),
          new TableCell({
            width: { size: INNER, type: WidthType.DXA },
            borders: CELL_NO_BORDERS,
            margins: { top: 0, bottom: 0, left: 190, right: 0 },
            children: content,
          }),
        ],
      }),
    ],
  });

  const lines = [];
  for (let index = 0; index < (item.lines ?? 0); index += 1) {
    lines.push(answerLine(190));
  }

  return [table, ...lines, spacer(120)];
}

function answerSheet(sections) {
  const parts = [];

  parts.push(
    new Paragraph({
      pageBreakBefore: true,
      spacing: { before: 0, after: 0 },
      children: [run("", { size: 2 })],
    }),
  );

  parts.push(
    new Table({
      width: { size: CONTENT, type: WidthType.DXA },
      columnWidths: [CONTENT],
      borders: NO_BORDERS,
      rows: [
        new TableRow({
          cantSplit: true,
          children: [
            new TableCell({
              width: { size: CONTENT, type: WidthType.DXA },
              shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.navy },
              borders: CELL_NO_BORDERS,
              margins: { top: 130, bottom: 130, left: 220, right: 220 },
              children: [
                new Paragraph({
                  tabStops: [{ type: TabStopType.RIGHT, position: CONTENT - 460 }],
                  spacing: { before: 0, after: 0 },
                  children: [
                    run("Hoja de respuestas", {
                      size: 23,
                      bold: true,
                      color: COLOR.white,
                    }),
                    new TextRun({ children: [new Tab()] }),
                    run("Escribe aquí la respuesta final de cada ítem.", {
                      size: 16,
                      color: COLOR.white,
                    }),
                  ],
                }),
              ],
            }),
          ],
        }),
      ],
    }),
  );

  const widths = [560, 1100, CONTENT - 1660];
  const rows = [];

  let number = 1;
  for (const section of sections) {
    for (const item of section.items) {
      const even = number % 2 === 0;

      rows.push(
        new TableRow({
          cantSplit: true,
          children: [
            new TableCell({
              width: { size: widths[0], type: WidthType.DXA },
              shading: {
                type: ShadingType.CLEAR,
                color: "auto",
                fill: even ? COLOR.pale : COLOR.white,
              },
              borders: {
                top: NONE,
                bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
                left: NONE,
                right: NONE,
              },
              margins: { top: 90, bottom: 90, left: 120, right: 60 },
              children: [
                new Paragraph({
                  spacing: { before: 0, after: 0 },
                  children: [run(String(number), { size: 18, bold: true, color: COLOR.navy })],
                }),
              ],
            }),
            new TableCell({
              width: { size: widths[1], type: WidthType.DXA },
              shading: {
                type: ShadingType.CLEAR,
                color: "auto",
                fill: even ? COLOR.pale : COLOR.white,
              },
              borders: {
                top: NONE,
                bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
                left: NONE,
                right: NONE,
              },
              margins: { top: 90, bottom: 90, left: 60, right: 60 },
              children: [
                new Paragraph({
                  spacing: { before: 0, after: 0 },
                  children: [
                    run(`${item.points} pts`, { size: 15, color: COLOR.gray }),
                  ],
                }),
              ],
            }),
            new TableCell({
              width: { size: widths[2], type: WidthType.DXA },
              shading: {
                type: ShadingType.CLEAR,
                color: "auto",
                fill: even ? COLOR.pale : COLOR.white,
              },
              borders: {
                top: NONE,
                bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
                left: NONE,
                right: NONE,
              },
              margins: { top: 90, bottom: 90, left: 60, right: 120 },
              children: [
                new Paragraph({ spacing: { before: 0, after: 0 }, children: [run("")] }),
              ],
            }),
          ],
        }),
      );

      number += 1;
    }
  }

  parts.push(
    new Table({
      width: { size: CONTENT, type: WidthType.DXA },
      columnWidths: widths,
      borders: NO_BORDERS,
      rows,
    }),
  );

  parts.push(spacer(180));

  parts.push(
    new Paragraph({
      spacing: { before: 0, after: 0, line: 250, lineRule: LineRuleType.AUTO },
      children: [
        run(
          "Entrega esta hoja junto con el examen. El procedimiento completo se califica en las páginas anteriores.",
          { size: 16, color: COLOR.gray },
        ),
      ],
    }),
  );

  return parts;
}

function solutionItem(item, number) {
  const content = [statementParagraph(item)];

  if (item.formula) content.push(formulaParagraph(item));

  if (item.parts) content.push(...partsParagraphs(item));

  if (item.table) {
    content.push(
      new Paragraph({ spacing: { before: 60, after: 60 }, children: [run("")] }),
      miniTable(item.table),
      new Paragraph({ spacing: { before: 60, after: 60 }, children: [run("")] }),
    );
  }

  const table = new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: [BADGE, INNER],
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        cantSplit: true,
        children: [
          badgeCell(item, number),
          new TableCell({
            width: { size: INNER, type: WidthType.DXA },
            borders: CELL_NO_BORDERS,
            margins: { top: 0, bottom: 0, left: 190, right: 0 },
            children: content,
          }),
        ],
      }),
    ],
  });

  const answer = new Paragraph({
    spacing: { before: 80, after: 40 },
    indent: { left: 190 },
    children: [
      run("Respuesta: ", { size: 19, bold: true, color: COLOR.teal }),
      run(latexToText(item.answer), { size: 19, bold: true, color: COLOR.navy }),
    ],
  });

  const steps = [
    new Paragraph({
      spacing: { before: 40, after: 40 },
      indent: { left: 190 },
      children: [
        run("Procedimiento:", { size: 18, bold: true, color: COLOR.navy }),
      ],
    }),
    ...item.steps.map(
      (step) =>
        new Paragraph({
          indent: { left: 420, hanging: 200 },
          spacing: { before: 0, after: 50, line: 246, lineRule: LineRuleType.AUTO },
          children: [
            run("•", { size: 17, bold: true, color: COLOR.teal }),
            run("  "),
            run(latexToText(step), { size: 18 }),
          ],
        }),
    ),
  ];

  return [table, answer, ...steps, spacer(80), rule(COLOR.light, 4, 4), spacer(120)];
}

function distributionSummary() {
  const widths = [5600, 2400, CONTENT - 8000];
  const rows = [
    ["Sección I · Factorización", "Ítems 1 – 5", "30"],
    ["Sección II · Trigonometría", "Ítems 6 – 10", "30"],
    ["Sección III · Funciones trigonométricas", "Ítems 11 – 15", "40"],
    ["Total", "15 ítems", "100"],
  ];

  const body = rows.map((row, index) => {
    const isTotal = index === rows.length - 1;

    return new TableRow({
      cantSplit: true,
      children: [row[0], row[1], row[2]].map((value, column) =>
        new TableCell({
          width: { size: widths[column], type: WidthType.DXA },
          shading: {
            type: ShadingType.CLEAR,
            color: "auto",
            fill: isTotal ? COLOR.paleTeal : index % 2 === 0 ? COLOR.white : COLOR.pale,
          },
          borders: {
            top: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
            bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
            left: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
            right: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
          },
          margins: { top: 70, bottom: 70, left: 100, right: 100 },
          children: [
            new Paragraph({
              alignment: column === 2 ? AlignmentType.CENTER : AlignmentType.LEFT,
              spacing: { before: 0, after: 0 },
              children: [
                run(value, {
                  size: 17,
                  bold: isTotal || column === 2,
                  color: column === 2 ? COLOR.navy : COLOR.text,
                }),
              ],
            }),
          ],
        }),
      ),
    });
  });

  return new Table({
    width: { size: CONTENT, type: WidthType.DXA },
    columnWidths: widths,
    borders: NO_BORDERS,
    rows: [
      new TableRow({
        tableHeader: true,
        cantSplit: true,
        children: [
          "Sección",
          "Ítems",
          "Puntos",
        ].map((label, index) =>
          new TableCell({
            width: { size: widths[index], type: WidthType.DXA },
            shading: { type: ShadingType.CLEAR, color: "auto", fill: COLOR.pale },
            borders: {
              top: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
              bottom: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
              left: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
              right: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light },
            },
            margins: { top: 70, bottom: 70, left: 100, right: 100 },
            children: [
              new Paragraph({
                alignment: index === 2 ? AlignmentType.CENTER : AlignmentType.LEFT,
                spacing: { before: 0, after: 0 },
                children: [run(label, { size: 16, bold: true, color: COLOR.navy })],
              }),
            ],
          }),
        ),
      }),
      ...body,
    ],
  });
}

function criteria() {
  const items = [
    "Respuesta correcta con procedimiento completo: 100% del valor del ítem.",
    "Procedimiento correcto con un error de cálculo: se recomienda otorgar el 50% del valor del ítem.",
    "Solo la respuesta correcta, sin procedimiento: se recomienda otorgar el 50% del valor del ítem.",
    "Los errores de redondeo de ±0,01 en longitudes y ±0,1° en ángulos no invalidan la respuesta.",
    "Tiempo sugerido: 12 minutos para la sección I, 15 minutos para la sección II y 18 minutos para la sección III.",
  ];

  const parts = [
    new Paragraph({
      spacing: { before: 0, after: 140 },
      children: [
        run("Criterios de corrección", { size: 22, bold: true, color: COLOR.navy }),
      ],
    }),
  ];

  for (const item of items) {
    parts.push(
      new Paragraph({
        indent: { left: 260, hanging: 200 },
        spacing: { before: 0, after: 80, line: 246, lineRule: LineRuleType.AUTO },
        children: [
          run("•", { size: 17, bold: true, color: COLOR.teal }),
          run("  "),
          run(item, { size: 18 }),
        ],
      }),
    );
  }

  return parts;
}

// ---------------------------------------------------------------------------
// Encabezado y pie de página
// ---------------------------------------------------------------------------
function runningHeader(version, isKey) {
  const { width, height } = logoPixels(18);
  const logo = fs.readFileSync(LOGO_PATH);

  return new Header({
    children: [
      new Table({
        width: { size: CONTENT, type: WidthType.DXA },
        columnWidths: [3400, CONTENT - 3400],
        borders: NO_BORDERS,
        rows: [
          new TableRow({
            children: [
              new TableCell({
                width: { size: 3400, type: WidthType.DXA },
                borders: CELL_NO_BORDERS,
                children: [
                  new Paragraph({
                    spacing: { before: 0, after: 0 },
                    children: [
                      new ImageRun({
                        type: "png",
                        data: logo,
                        transformation: { width, height },
                      }),
                    ],
                  }),
                ],
              }),
              new TableCell({
                width: { size: CONTENT - 3400, type: WidthType.DXA },
                borders: CELL_NO_BORDERS,
                verticalAlign: VerticalAlign.CENTER,
                children: [
                  new Paragraph({
                    alignment: AlignmentType.RIGHT,
                    spacing: { before: 0, after: 0 },
                    children: [
                      run(
                        isKey
                          ? `Solucionario · Evaluación de Matemática · Versión ${version.id}`
                          : `Evaluación de Matemática · 45 minutos · Versión ${version.id}`,
                        { size: 15, bold: true, color: COLOR.navy },
                      ),
                    ],
                  }),
                ],
              }),
            ],
          }),
        ],
      }),
      rule(COLOR.light, 6, 4),
    ],
  });
}

function pageFooter(isKey) {
  return new Footer({
    children: [
      new Paragraph({
        tabStops: [{ type: TabStopType.RIGHT, position: CONTENT }],
        border: {
          top: { style: BorderStyle.SINGLE, size: 4, color: COLOR.light, space: 4 },
        },
        spacing: { before: 60, after: 0 },
        children: [
          run(
            isKey
              ? "Solucionario · Evaluación de Matemática · 45 minutos"
              : "Evaluación de Matemática · 45 minutos · 100 puntos",
            { size: 14, color: COLOR.gray },
          ),
          new TextRun({ children: [new Tab()] }),
          run("Página ", { size: 14, color: COLOR.gray }),
          new TextRun({
            children: [PageNumber.CURRENT],
            font: FONT,
            size: 14,
            color: COLOR.gray,
          }),
          run(" de ", { size: 14, color: COLOR.gray }),
          new TextRun({
            children: [PageNumber.TOTAL_PAGES],
            font: FONT,
            size: 14,
            color: COLOR.gray,
          }),
        ],
      }),
    ],
  });
}

// ---------------------------------------------------------------------------
// Construcción de documentos
// ---------------------------------------------------------------------------
function makeDocument({ version, sections, isKey }) {
  const children = cover(version, isKey, sections);

  let number = 1;

  for (const section of sections) {
    if (number > 1) children.push(spacer(220));

    children.push(sectionHeader(section));
    children.push(sectionInstructions(section));

    for (const item of section.items) {
      if (isKey) {
        children.push(...solutionItem(item, number));
      } else {
        children.push(...examItem(item, number));
      }

      number += 1;
    }
  }

  if (isKey) {
    children.push(spacer(120));
    children.push(...criteria());
  } else {
    children.push(...answerSheet(sections));
  }

  return new Document({
    creator: "Mate Dual Brücke",
    title: isKey
      ? `Solucionario · Evaluación de Matemática · 45 minutos · Versión ${version.id}`
      : `Evaluación de Matemática · 45 minutos · Versión ${version.id}`,
    description:
      "Factorización, Trigonometría y Funciones trigonométricas. 15 ítems, 100 puntos, 45 minutos.",
    styles: {
      default: {
        document: {
          run: { font: FONT, size: 20, color: COLOR.text },
          paragraph: {
            spacing: { line: 250, lineRule: LineRuleType.AUTO },
          },
        },
      },
    },
    sections: [
      {
        properties: {
          titlePage: true,
          page: {
            size: { width: PAGE_WIDTH, height: PAGE_HEIGHT },
            margin: {
              top: 900,
              right: MARGIN,
              bottom: 900,
              left: MARGIN,
              header: 420,
              footer: 420,
            },
          },
        },
        headers: {
          default: runningHeader(version, isKey),
          first: new Header({ children: [spacer(200)] }),
        },
        footers: {
          default: pageFooter(isKey),
          first: pageFooter(isKey),
        },
        children,
      },
    ],
  });
}

async function main() {
  fs.mkdirSync(OUTPUT_DIR, { recursive: true });

  const bank = loadFactorizacionBank();
  const used = new Set();
  const results = [];

  for (const version of VERSIONS) {
    const sections = buildSections(version, bank);

    for (const order of version.orders) {
      if (used.has(order)) {
        throw new Error(`El ejercicio ${order} se repite entre versiones.`);
      }
      used.add(order);
    }

    for (const isKey of [false, true]) {
      const document = makeDocument({ version, sections, isKey });
      const buffer = await Packer.toBuffer(document);
      const filename = `evaluacion-45-minutos-version-${version.id}${
        isKey ? "-solucionario" : ""
      }.docx`;
      const target = path.join(OUTPUT_DIR, filename);

      fs.writeFileSync(target, buffer);

      const points = sections.reduce(
        (sum, section) =>
          sum + section.items.reduce((total, item) => total + item.points, 0),
        0,
      );

      results.push({
        filename,
        bytes: buffer.length,
        items: sections.reduce((sum, section) => sum + section.items.length, 0),
        points,
      });
    }
  }

  console.log("Evaluación en Word:");
  for (const result of results) {
    console.log(
      `  ${result.filename} · ${result.items} ítems · ${result.points} puntos · ${(
        result.bytes / 1024
      ).toFixed(1)} KB`,
    );
  }
  console.log(`Total: ${results.length} documentos en public/docs/evaluacion-word`);
}

if (require.main === module) {
  main().catch((error) => {
    console.error(error);
    process.exit(1);
  });
}

module.exports = { buildSections, makeDocument, VERSIONS };

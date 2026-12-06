-- ============================================================
--  Matemódulos · Evaluación de expresiones algebraicas · 100 ejercicios
--
--  Requisitos:
--    1. Haber ejecutado schema.sql
--    2. Haber ejecutado migration-student-variants.sql
--
--  100 evaluaciones con respuesta numérica. Se sustituyen valores enteros (también negativos) en expresiones lineales, cuadráticas, de dos variables, distributivas, productos de binomios y cocientes. El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).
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
  'Evaluación de expresiones algebraicas · 100 ejercicios',
  'evaluacion-expresiones-algebraicas-100',
  '100 ejercicios con respuesta numérica para evaluar expresiones algebraicas: lineales, cuadráticas, con dos variables, distributivas, productos de binomios y expresiones racionales.',
  14,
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
    (
      'Evalúa $2x - 9$ para $x = -5$.',
      'numeric',
      null::jsonb,
      null::integer,
      -19::numeric,
      0.000001::numeric,
      'Sustituimos $x = -5$: $2(-5) - 9 = -19$.',
      1
    ),
    (
      'Evalúa $2x + 1$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      -7::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $2(-4) + 1 = -7$.',
      2
    ),
    (
      'Evalúa $3x - 8$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      -17::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$: $3(-3) - 8 = -17$.',
      3
    ),
    (
      'Evalúa $3x + 2$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      -1::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $3(-1) + 2 = -1$.',
      4
    ),
    (
      'Evalúa $4x - 7$ para $x = 0$.',
      'numeric',
      null::jsonb,
      null::integer,
      -7::numeric,
      0.000001::numeric,
      'Sustituimos $x = 0$: $4(0) - 7 = -7$.',
      5
    ),
    (
      'Evalúa $4x + 3$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      11::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $4(2) + 3 = 11$.',
      6
    ),
    (
      'Evalúa $5x - 6$ para $x = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      9::numeric,
      0.000001::numeric,
      'Sustituimos $x = 3$: $5(3) - 6 = 9$.',
      7
    ),
    (
      'Evalúa $5x + 4$ para $x = 5$.',
      'numeric',
      null::jsonb,
      null::integer,
      29::numeric,
      0.000001::numeric,
      'Sustituimos $x = 5$: $5(5) + 4 = 29$.',
      8
    ),
    (
      'Evalúa $6x - 4$ para $x = -5$.',
      'numeric',
      null::jsonb,
      null::integer,
      -34::numeric,
      0.000001::numeric,
      'Sustituimos $x = -5$: $6(-5) - 4 = -34$.',
      9
    ),
    (
      'Evalúa $6x + 6$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      -12::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$: $6(-3) + 6 = -12$.',
      10
    ),
    (
      'Evalúa $7x - 3$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      -17::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$: $7(-2) - 3 = -17$.',
      11
    ),
    (
      'Evalúa $7x + 7$ para $x = 0$.',
      'numeric',
      null::jsonb,
      null::integer,
      7::numeric,
      0.000001::numeric,
      'Sustituimos $x = 0$: $7(0) + 7 = 7$.',
      12
    ),
    (
      'Evalúa $8x - 2$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$: $8(1) - 2 = 6$.',
      13
    ),
    (
      'Evalúa $8x + 8$ para $x = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      32::numeric,
      0.000001::numeric,
      'Sustituimos $x = 3$: $8(3) + 8 = 32$.',
      14
    ),
    (
      'Evalúa $9x - 1$ para $x = 4$.',
      'numeric',
      null::jsonb,
      null::integer,
      35::numeric,
      0.000001::numeric,
      'Sustituimos $x = 4$: $9(4) - 1 = 35$.',
      15
    ),
    (
      'Evalúa $x^{2} - 9x - 9$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      43::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $1(-4)^{2} - 9(-4) - 9 = 43$.',
      16
    ),
    (
      'Evalúa $x^{2} - 3x - 3$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      1::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $1(-1)^{2} - 3(-1) - 3 = 1$.',
      17
    ),
    (
      'Evalúa $x^{2} + 3x + 3$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      13::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $1(2)^{2} + 3(2) + 3 = 13$.',
      18
    ),
    (
      'Evalúa $2x^{2} - 9x - 9$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      59::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $2(-4)^{2} - 9(-4) - 9 = 59$.',
      19
    ),
    (
      'Evalúa $2x^{2} - 3x - 3$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $2(-1)^{2} - 3(-1) - 3 = 2$.',
      20
    ),
    (
      'Evalúa $2x^{2} + 3x + 3$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      17::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $2(2)^{2} + 3(2) + 3 = 17$.',
      21
    ),
    (
      'Evalúa $3x^{2} - 9x - 9$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      75::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $3(-4)^{2} - 9(-4) - 9 = 75$.',
      22
    ),
    (
      'Evalúa $3x^{2} - 3x - 3$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $3(-1)^{2} - 3(-1) - 3 = 3$.',
      23
    ),
    (
      'Evalúa $3x^{2} + 3x + 3$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      21::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $3(2)^{2} + 3(2) + 3 = 21$.',
      24
    ),
    (
      'Evalúa $4x^{2} - 9x - 9$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      91::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $4(-4)^{2} - 9(-4) - 9 = 91$.',
      25
    ),
    (
      'Evalúa $4x^{2} - 3x - 3$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $4(-1)^{2} - 3(-1) - 3 = 4$.',
      26
    ),
    (
      'Evalúa $4x^{2} + 3x + 3$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      25::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $4(2)^{2} + 3(2) + 3 = 25$.',
      27
    ),
    (
      'Evalúa $5x^{2} - 9x - 9$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      107::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $5(-4)^{2} - 9(-4) - 9 = 107$.',
      28
    ),
    (
      'Evalúa $5x^{2} - 3x - 3$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $5(-1)^{2} - 3(-1) - 3 = 5$.',
      29
    ),
    (
      'Evalúa $5x^{2} + 3x + 3$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      29::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $5(2)^{2} + 3(2) + 3 = 29$.',
      30
    ),
    (
      'Evalúa $2x^{2} - 5xy - 5y^{2}$ para $x = -3$ y $y = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      -72::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$ y $y = -3$: $2(-3)^{2} - 5(-3)(-3) - 5(-3)^{2} = -72$.',
      31
    ),
    (
      'Evalúa $2x^{2} + 5xy - 3y^{2}$ para $x = 0$ y $y = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      -27::numeric,
      0.000001::numeric,
      'Sustituimos $x = 0$ y $y = -3$: $2(0)^{2} + 5(0)(-3) - 3(-3)^{2} = -27$.',
      32
    ),
    (
      'Evalúa $2x^{2} + 5xy$ para $x = 3$ y $y = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      -27::numeric,
      0.000001::numeric,
      'Sustituimos $x = 3$ y $y = -3$: $2(3)^{2} + 5(3)(-3) + 0(-3)^{2} = -27$.',
      33
    ),
    (
      'Evalúa $2x^{2} + 4xy + 3y^{2}$ para $x = -1$ y $y = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      22::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$ y $y = -2$: $2(-1)^{2} + 4(-1)(-2) + 3(-2)^{2} = 22$.',
      34
    ),
    (
      'Evalúa $2x^{2} + 3xy - 5y^{2}$ para $x = 3$ y $y = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      -20::numeric,
      0.000001::numeric,
      'Sustituimos $x = 3$ y $y = -2$: $2(3)^{2} + 3(3)(-2) - 5(-2)^{2} = -20$.',
      35
    ),
    (
      'Evalúa $2x^{2} + 2xy - 2y^{2}$ para $x = -1$ y $y = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$ y $y = -1$: $2(-1)^{2} + 2(-1)(-1) - 2(-1)^{2} = 2$.',
      36
    ),
    (
      'Evalúa $2x^{2} + 2xy + y^{2}$ para $x = 2$ y $y = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$ y $y = -1$: $2(2)^{2} + 2(2)(-1) + 1(-1)^{2} = 5$.',
      37
    ),
    (
      'Evalúa $2x^{2} + xy + 4y^{2}$ para $x = -2$ y $y = 0$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$ y $y = 0$: $2(-2)^{2} + 1(-2)(0) + 4(0)^{2} = 8$.',
      38
    ),
    (
      'Evalúa $2x^{2} - 4y^{2}$ para $x = 2$ y $y = 0$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$ y $y = 0$: $2(2)^{2} + 0(2)(0) - 4(0)^{2} = 8$.',
      39
    ),
    (
      'Evalúa $2x^{2} - xy - y^{2}$ para $x = -2$ y $y = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      9::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$ y $y = 1$: $2(-2)^{2} - 1(-2)(1) - 1(1)^{2} = 9$.',
      40
    ),
    (
      'Evalúa $2x^{2} - xy + 2y^{2}$ para $x = 1$ y $y = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$ y $y = 1$: $2(1)^{2} - 1(1)(1) + 2(1)^{2} = 3$.',
      41
    ),
    (
      'Evalúa $2x^{2} - 2xy + 5y^{2}$ para $x = -3$ y $y = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      50::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$ y $y = 2$: $2(-3)^{2} - 2(-3)(2) + 5(2)^{2} = 50$.',
      42
    ),
    (
      'Evalúa $2x^{2} - 3xy - 3y^{2}$ para $x = 1$ y $y = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      -16::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$ y $y = 2$: $2(1)^{2} - 3(1)(2) - 3(2)^{2} = -16$.',
      43
    ),
    (
      'Evalúa $2x^{2} - 4xy$ para $x = -3$ y $y = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      54::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$ y $y = 3$: $2(-3)^{2} - 4(-3)(3) + 0(3)^{2} = 54$.',
      44
    ),
    (
      'Evalúa $2x^{2} - 4xy + 3y^{2}$ para $x = 0$ y $y = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      27::numeric,
      0.000001::numeric,
      'Sustituimos $x = 0$ y $y = 3$: $2(0)^{2} - 4(0)(3) + 3(3)^{2} = 27$.',
      45
    ),
    (
      'Evalúa $2(x + 1) - 3(x - 1)$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$ y resolvemos: $2(-3 + 1) - 3(-3 - 1) = 2(-2) - 3(-4) = -4 - -12 = 8$.',
      46
    ),
    (
      'Evalúa $2(x + 5) - 3(x - 5)$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      23::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$ y resolvemos: $2(2 + 5) - 3(2 - 5) = 2(7) - 3(-3) = 14 - -9 = 23$.',
      47
    ),
    (
      'Evalúa $2(x + 4) - 4(x - 4)$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      22::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$ y resolvemos: $2(1 + 4) - 4(1 - 4) = 2(5) - 4(-3) = 10 - -12 = 22$.',
      48
    ),
    (
      'Evalúa $2(x + 3) - 5(x - 3)$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      24::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$ y resolvemos: $2(-1 + 3) - 5(-1 - 3) = 2(2) - 5(-4) = 4 - -20 = 24$.',
      49
    ),
    (
      'Evalúa $3(x + 2) - 2(x - 2)$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$ y resolvemos: $3(-2 + 2) - 2(-2 - 2) = 3(0) - 2(-4) = 0 - -8 = 8$.',
      50
    ),
    (
      'Evalúa $3(x + 1) - 4(x - 1)$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      10::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$ y resolvemos: $3(-3 + 1) - 4(-3 - 1) = 3(-2) - 4(-4) = -6 - -16 = 10$.',
      51
    ),
    (
      'Evalúa $3(x + 5) - 4(x - 5)$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      33::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$ y resolvemos: $3(2 + 5) - 4(2 - 5) = 3(7) - 4(-3) = 21 - -12 = 33$.',
      52
    ),
    (
      'Evalúa $3(x + 4) - 5(x - 4)$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      30::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$ y resolvemos: $3(1 + 4) - 5(1 - 4) = 3(5) - 5(-3) = 15 - -15 = 30$.',
      53
    ),
    (
      'Evalúa $4(x + 3) - 2(x - 3)$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      16::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$ y resolvemos: $4(-1 + 3) - 2(-1 - 3) = 4(2) - 2(-4) = 8 - -8 = 16$.',
      54
    ),
    (
      'Evalúa $4(x + 2) - 3(x - 2)$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$ y resolvemos: $4(-2 + 2) - 3(-2 - 2) = 4(0) - 3(-4) = 0 - -12 = 12$.',
      55
    ),
    (
      'Evalúa $4(x + 1) - 5(x - 1)$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$ y resolvemos: $4(-3 + 1) - 5(-3 - 1) = 4(-2) - 5(-4) = -8 - -20 = 12$.',
      56
    ),
    (
      'Evalúa $4(x + 5) - 5(x - 5)$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      43::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$ y resolvemos: $4(2 + 5) - 5(2 - 5) = 4(7) - 5(-3) = 28 - -15 = 43$.',
      57
    ),
    (
      'Evalúa $5(x + 4) - 2(x - 4)$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      31::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$ y resolvemos: $5(1 + 4) - 2(1 - 4) = 5(5) - 2(-3) = 25 - -6 = 31$.',
      58
    ),
    (
      'Evalúa $5(x + 3) - 3(x - 3)$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      22::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$ y resolvemos: $5(-1 + 3) - 3(-1 - 3) = 5(2) - 3(-4) = 10 - -12 = 22$.',
      59
    ),
    (
      'Evalúa $5(x + 2) - 4(x - 2)$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      16::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$ y resolvemos: $5(-2 + 2) - 4(-2 - 2) = 5(0) - 4(-4) = 0 - -16 = 16$.',
      60
    ),
    (
      'Evalúa $(x + 1)(x - 1)$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      15::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $(-4 + 1)(-4 - 1) = -3 \cdot -5 = 15$.',
      61
    ),
    (
      'Evalúa $(x + 1)(x - 9)$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      39::numeric,
      0.000001::numeric,
      'Sustituimos $x = -4$: $(-4 + 1)(-4 - 9) = -3 \cdot -13 = 39$.',
      62
    ),
    (
      'Evalúa $(x + 2)(x - 8)$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      11::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$: $(-3 + 2)(-3 - 8) = -1 \cdot -11 = 11$.',
      63
    ),
    (
      'Evalúa $(x + 3)(x - 7)$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      -9::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$: $(-2 + 3)(-2 - 7) = 1 \cdot -9 = -9$.',
      64
    ),
    (
      'Evalúa $(x + 4)(x - 6)$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      -21::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $(-1 + 4)(-1 - 6) = 3 \cdot -7 = -21$.',
      65
    ),
    (
      'Evalúa $(x + 5)(x - 5)$ para $x = 0$.',
      'numeric',
      null::jsonb,
      null::integer,
      -25::numeric,
      0.000001::numeric,
      'Sustituimos $x = 0$: $(0 + 5)(0 - 5) = 5 \cdot -5 = -25$.',
      66
    ),
    (
      'Evalúa $(x + 6)(x - 4)$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      -21::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$: $(1 + 6)(1 - 4) = 7 \cdot -3 = -21$.',
      67
    ),
    (
      'Evalúa $(x + 7)(x - 3)$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      -9::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $(2 + 7)(2 - 3) = 9 \cdot -1 = -9$.',
      68
    ),
    (
      'Evalúa $(x + 8)(x - 2)$ para $x = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      11::numeric,
      0.000001::numeric,
      'Sustituimos $x = 3$: $(3 + 8)(3 - 2) = 11 \cdot 1 = 11$.',
      69
    ),
    (
      'Evalúa $(x + 9)(x - 1)$ para $x = 4$.',
      'numeric',
      null::jsonb,
      null::integer,
      39::numeric,
      0.000001::numeric,
      'Sustituimos $x = 4$: $(4 + 9)(4 - 1) = 13 \cdot 3 = 39$.',
      70
    ),
    (
      'Evalúa $(2x + 2)(2x + 2)$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      16::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$: $(2(-3) + 2)(2(-3) + 2) = -4 \cdot -4 = 16$.',
      71
    ),
    (
      'Evalúa $(2x + 3)(4x + 3)$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      35::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$: $(2(1) + 3)(4(1) + 3) = 5 \cdot 7 = 35$.',
      72
    ),
    (
      'Evalúa $(2x + 5)(2x + 5)$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      1::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$: $(2(-2) + 5)(2(-2) + 5) = 1 \cdot 1 = 1$.',
      73
    ),
    (
      'Evalúa $(3x + 2)(5x + 2)$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      96::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $(3(2) + 2)(5(2) + 2) = 8 \cdot 12 = 96$.',
      74
    ),
    (
      'Evalúa $(3x + 4)(3x + 4)$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      1::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $(3(-1) + 4)(3(-1) + 4) = 1 \cdot 1 = 1$.',
      75
    ),
    (
      'Evalúa $(4x + 2)(2x + 2)$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      40::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$: $(4(-3) + 2)(2(-3) + 2) = -10 \cdot -4 = 40$.',
      76
    ),
    (
      'Evalúa $(4x + 3)(4x + 3)$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      49::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$: $(4(1) + 3)(4(1) + 3) = 7 \cdot 7 = 49$.',
      77
    ),
    (
      'Evalúa $(4x + 5)(2x + 5)$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      -3::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$: $(4(-2) + 5)(2(-2) + 5) = -3 \cdot 1 = -3$.',
      78
    ),
    (
      'Evalúa $(5x + 2)(5x + 2)$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      144::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $(5(2) + 2)(5(2) + 2) = 12 \cdot 12 = 144$.',
      79
    ),
    (
      'Evalúa $(5x + 4)(3x + 4)$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      -1::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $(5(-1) + 4)(3(-1) + 4) = -1 \cdot 1 = -1$.',
      80
    ),
    (
      'Evalúa $\frac{2x - 5}{2x - 4}$ para $x = -4$.',
      'numeric',
      null::jsonb,
      null::integer,
      1.083333::numeric,
      0.001::numeric,
      'Sustituimos $x = -4$: $\frac{2(-4) - 5}{2(-4) - 4} = \frac{-13}{-12} = \frac{13}{12}$.',
      81
    ),
    (
      'Evalúa $\frac{2x - 3}{2x + 2}$ para $x = 4$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.5::numeric,
      0.000001::numeric,
      'Sustituimos $x = 4$: $\frac{2(4) - 3}{2(4) + 2} = \frac{5}{10} = \frac{1}{2}$.',
      82
    ),
    (
      'Evalúa $\frac{2x - 1}{3x + 1}$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      1.5::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $\frac{2(-1) - 1}{3(-1) + 1} = \frac{-3}{-2} = \frac{3}{2}$.',
      83
    ),
    (
      'Evalúa $\frac{2x + 1}{4x}$ para $x = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.583333::numeric,
      0.001::numeric,
      'Sustituimos $x = 3$: $\frac{2(3) + 1}{4(3) + 0} = \frac{7}{12} = \frac{7}{12}$.',
      84
    ),
    (
      'Evalúa $\frac{2x + 3}{5x}$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.2::numeric,
      0.000001::numeric,
      'Sustituimos $x = -3$: $\frac{2(-3) + 3}{5(-3) + 0} = \frac{-3}{-15} = \frac{1}{5}$.',
      85
    ),
    (
      'Evalúa $\frac{3x - 5}{2x - 5}$ para $x = 3$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Sustituimos $x = 3$: $\frac{3(3) - 5}{2(3) - 5} = \frac{4}{1} = 4$.',
      86
    ),
    (
      'Evalúa $\frac{3x - 3}{2x + 3}$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.428571::numeric,
      0.001::numeric,
      'Sustituimos $x = 2$: $\frac{3(2) - 3}{2(2) + 3} = \frac{3}{7} = \frac{3}{7}$.',
      87
    ),
    (
      'Evalúa $\frac{3x - 1}{3x + 2}$ para $x = -2$.',
      'numeric',
      null::jsonb,
      null::integer,
      1.75::numeric,
      0.000001::numeric,
      'Sustituimos $x = -2$: $\frac{3(-2) - 1}{3(-2) + 2} = \frac{-7}{-4} = \frac{7}{4}$.',
      88
    ),
    (
      'Evalúa $\frac{3x + 1}{4x}$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.875::numeric,
      0.000001::numeric,
      'Sustituimos $x = 2$: $\frac{3(2) + 1}{4(2) + 0} = \frac{7}{8} = \frac{7}{8}$.',
      89
    ),
    (
      'Evalúa $\frac{3x + 3}{5x - 2}$ para $x = -3$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.352941::numeric,
      0.001::numeric,
      'Sustituimos $x = -3$: $\frac{3(-3) + 3}{5(-3) - 2} = \frac{-6}{-17} = \frac{6}{17}$.',
      90
    ),
    (
      'Evalúa $\frac{3x + 5}{5x + 5}$ para $x = 4$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.68::numeric,
      0.000001::numeric,
      'Sustituimos $x = 4$: $\frac{3(4) + 5}{5(4) + 5} = \frac{17}{25} = \frac{17}{25}$.',
      91
    ),
    (
      'Evalúa $\frac{4x - 3}{2x + 4}$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Sustituimos $x = 1$: $\frac{4(1) - 3}{2(1) + 4} = \frac{1}{6} = \frac{1}{6}$.',
      92
    ),
    (
      'Evalúa $\frac{4x - 1}{3x + 1}$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      2.5::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $\frac{4(-1) - 1}{3(-1) + 1} = \frac{-5}{-2} = \frac{5}{2}$.',
      93
    ),
    (
      'Evalúa $\frac{4x + 1}{4x - 1}$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      1.285714::numeric,
      0.001::numeric,
      'Sustituimos $x = 2$: $\frac{4(2) + 1}{4(2) - 1} = \frac{9}{7} = \frac{9}{7}$.',
      94
    ),
    (
      'Evalúa $\frac{4x + 3}{5x - 3}$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      3.5::numeric,
      0.000001::numeric,
      'Sustituimos $x = 1$: $\frac{4(1) + 3}{5(1) - 3} = \frac{7}{2} = \frac{7}{2}$.',
      95
    ),
    (
      'Evalúa $\frac{5x - 5}{2x - 5}$ para $x = 4$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'Sustituimos $x = 4$: $\frac{5(4) - 5}{2(4) - 5} = \frac{15}{3} = 5$.',
      96
    ),
    (
      'Evalúa $\frac{5x - 3}{2x + 5}$ para $x = 1$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.285714::numeric,
      0.001::numeric,
      'Sustituimos $x = 1$: $\frac{5(1) - 3}{2(1) + 5} = \frac{2}{7} = \frac{2}{7}$.',
      97
    ),
    (
      'Evalúa $\frac{5x - 1}{3x + 1}$ para $x = -1$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'Sustituimos $x = -1$: $\frac{5(-1) - 1}{3(-1) + 1} = \frac{-6}{-2} = 3$.',
      98
    ),
    (
      'Evalúa $\frac{5x + 1}{4x - 1}$ para $x = 2$.',
      'numeric',
      null::jsonb,
      null::integer,
      1.571429::numeric,
      0.001::numeric,
      'Sustituimos $x = 2$: $\frac{5(2) + 1}{4(2) - 1} = \frac{11}{7} = \frac{11}{7}$.',
      99
    ),
    (
      'Evalúa $\frac{5x + 3}{5x - 5}$ para $x = 0$.',
      'numeric',
      null::jsonb,
      null::integer,
      -0.6::numeric,
      0.000001::numeric,
      'Sustituimos $x = 0$: $\frac{5(0) + 3}{5(0) - 5} = \frac{3}{-5} = -\frac{3}{5}$.',
      100
    )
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
  select id from public.modules where slug = 'evaluacion-expresiones-algebraicas-100'
) as m
where not exists (
  select 1
  from public.exercises e
  where e.module_id = m.id
);

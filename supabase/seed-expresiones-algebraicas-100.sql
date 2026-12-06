-- ============================================================
--  Matemódulos · Expresiones algebraicas · 100 ejercicios
--
--  Requisitos:
--    1. Haber ejecutado schema.sql
--    2. Haber ejecutado migration-student-variants.sql
--
--  100 ejercicios de opción múltiple. Cada pregunta tiene una sola opción correcta y las tres restantes recogen errores frecuentes (signos, coeficientes o exponentes). El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).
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
  'Expresiones algebraicas · 100 ejercicios',
  'expresiones-algebraicas-100',
  '100 ejercicios de opción múltiple para simplificar expresiones algebraicas: términos semejantes, propiedad distributiva, suma y resta de polinomios, multiplicación de monomios y producto de binomios.',
  13,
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
      'Simplifica $2x + 3x - 9$.',
      'multiple_choice',
      jsonb_build_array('$5x - 9$', '$6x - 9$', '$5x + 9$', '$-4x$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=2$ y $b=3$ queda $5x$. El término constante $-9$ se conserva. Resultado: $5x - 9$.',
      1
    ),
    (
      'Simplifica $2x + 8x - 2$.',
      'multiple_choice',
      jsonb_build_array('$16x - 2$', '$10x - 2$', '$10x + 2$', '$8x$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=2$ y $b=8$ queda $10x$. El término constante $-2$ se conserva. Resultado: $10x - 2$.',
      2
    ),
    (
      'Simplifica $3x + 6x + 6$.',
      'multiple_choice',
      jsonb_build_array('$18x + 6$', '$9x - 6$', '$9x + 6$', '$15x$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=3$ y $b=6$ queda $9x$. El término constante $6$ se conserva. Resultado: $9x + 6$.',
      3
    ),
    (
      'Simplifica $4x + 5x - 6$.',
      'multiple_choice',
      jsonb_build_array('$20x - 6$', '$9x + 6$', '$3x$', '$9x - 6$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=4$ y $b=5$ queda $9x$. El término constante $-6$ se conserva. Resultado: $9x - 6$.',
      4
    ),
    (
      'Simplifica $5x + 3x + 2$.',
      'multiple_choice',
      jsonb_build_array('$8x + 2$', '$15x + 2$', '$8x - 2$', '$10x$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=5$ y $b=3$ queda $8x$. El término constante $2$ se conserva. Resultado: $8x + 2$.',
      5
    ),
    (
      'Simplifica $6x + 2x - 9$.',
      'multiple_choice',
      jsonb_build_array('$12x - 9$', '$8x - 9$', '$8x + 9$', '$-x$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=6$ y $b=2$ queda $8x$. El término constante $-9$ se conserva. Resultado: $8x - 9$.',
      6
    ),
    (
      'Simplifica $6x + 8x - 2$.',
      'multiple_choice',
      jsonb_build_array('$48x - 2$', '$14x + 2$', '$14x - 2$', '$12x$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=6$ y $b=8$ queda $14x$. El término constante $-2$ se conserva. Resultado: $14x - 2$.',
      7
    ),
    (
      'Simplifica $7x + 6x + 6$.',
      'multiple_choice',
      jsonb_build_array('$42x + 6$', '$13x - 6$', '$19x$', '$13x + 6$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=7$ y $b=6$ queda $13x$. El término constante $6$ se conserva. Resultado: $13x + 6$.',
      8
    ),
    (
      'Simplifica $8x + 5x - 6$.',
      'multiple_choice',
      jsonb_build_array('$13x - 6$', '$40x - 6$', '$13x + 6$', '$7x$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=8$ y $b=5$ queda $13x$. El término constante $-6$ se conserva. Resultado: $13x - 6$.',
      9
    ),
    (
      'Simplifica $9x + 3x + 2$.',
      'multiple_choice',
      jsonb_build_array('$27x + 2$', '$12x + 2$', '$12x - 2$', '$14x$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes en $x$: $a x + b x = (a + b)x$. Con $a=9$ y $b=3$ queda $12x$. El término constante $2$ se conserva. Resultado: $12x + 2$.',
      10
    ),
    (
      'Simplifica $x^{2} + x + x^{2} - 9$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} + x - 9$', '$x^{2} + x - 9$', '$2x^{2} + x + 9$', '$2x^{2} - 8x$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=1$, $b=1$, $c=1$ y $d=-9$: $2x^{2} + x - 9$.',
      11
    ),
    (
      'Simplifica $5x^{2} + 5x + 5x^{2} - 8$.',
      'multiple_choice',
      jsonb_build_array('$25x^{2} + 5x - 8$', '$10x^{2} + 5x - 8$', '$10x^{2} + 5x + 8$', '$10x^{2} - 3x$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=5$, $b=5$, $c=5$ y $d=-8$: $10x^{2} + 5x - 8$.',
      12
    ),
    (
      'Simplifica $4x^{2} + 4x + 4x^{2} - 6$.',
      'multiple_choice',
      jsonb_build_array('$16x^{2} + 4x - 6$', '$8x^{2} + 4x + 6$', '$8x^{2} + 4x - 6$', '$8x^{2} - 2x$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=4$, $b=4$, $c=4$ y $d=-6$: $8x^{2} + 4x - 6$.',
      13
    ),
    (
      'Simplifica $3x^{2} + 3x + 3x^{2} - 4$.',
      'multiple_choice',
      jsonb_build_array('$9x^{2} + 3x - 4$', '$6x^{2} + 3x + 4$', '$6x^{2} - x$', '$6x^{2} + 3x - 4$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=3$, $b=3$, $c=3$ y $d=-4$: $6x^{2} + 3x - 4$.',
      14
    ),
    (
      'Simplifica $3x^{2} + 2x + 2x^{2} - 2$.',
      'multiple_choice',
      jsonb_build_array('$5x^{2} + 2x - 2$', '$6x^{2} + 2x - 2$', '$5x^{2} + 2x + 2$', '$5x^{2}$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=3$, $b=2$, $c=2$ y $d=-2$: $5x^{2} + 2x - 2$.',
      15
    ),
    (
      'Simplifica $x^{2} + x + x^{2} + 1$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} + x + 1$', '$2x^{2} + x + 1$', '$2x^{2} + x - 1$', '$2x^{2} + 2x$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=1$, $b=1$, $c=1$ y $d=1$: $2x^{2} + x + 1$.',
      16
    ),
    (
      'Simplifica $5x^{2} + 5x + 5x^{2} + 2$.',
      'multiple_choice',
      jsonb_build_array('$25x^{2} + 5x + 2$', '$10x^{2} + 5x - 2$', '$10x^{2} + 5x + 2$', '$10x^{2} + 7x$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=5$, $b=5$, $c=5$ y $d=2$: $10x^{2} + 5x + 2$.',
      17
    ),
    (
      'Simplifica $4x^{2} + 4x + 4x^{2} + 4$.',
      'multiple_choice',
      jsonb_build_array('$16x^{2} + 4x + 4$', '$8x^{2} + 4x - 4$', '$8x^{2} + 8x$', '$8x^{2} + 4x + 4$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=4$, $b=4$, $c=4$ y $d=4$: $8x^{2} + 4x + 4$.',
      18
    ),
    (
      'Simplifica $3x^{2} + 3x + 3x^{2} + 6$.',
      'multiple_choice',
      jsonb_build_array('$6x^{2} + 3x + 6$', '$9x^{2} + 3x + 6$', '$6x^{2} + 3x - 6$', '$6x^{2} + 9x$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=3$, $b=3$, $c=3$ y $d=6$: $6x^{2} + 3x + 6$.',
      19
    ),
    (
      'Simplifica $3x^{2} + 2x + 2x^{2} + 8$.',
      'multiple_choice',
      jsonb_build_array('$6x^{2} + 2x + 8$', '$5x^{2} + 2x + 8$', '$5x^{2} + 2x - 8$', '$5x^{2} + 10x$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Agrupamos los términos semejantes: $a x^{2} + b x + c x^{2} + d = (a+c)x^{2} + b x + d$. Con $a=3$, $b=2$, $c=2$ y $d=8$: $5x^{2} + 2x + 8$.',
      20
    ),
    (
      'Simplifica $2(3x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$6x - 18$', '$6x - 9$', '$5x - 18$', '$6x + 18$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $2 \cdot 3x + 2 \cdot (-9) = 6x - 18$.',
      21
    ),
    (
      'Simplifica $2(5x + 2)$.',
      'multiple_choice',
      jsonb_build_array('$10x + 2$', '$10x + 4$', '$7x + 4$', '$10x - 4$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $2 \cdot 5x + 2 \cdot (2) = 10x + 4$.',
      22
    ),
    (
      'Simplifica $3(3x - 6)$.',
      'multiple_choice',
      jsonb_build_array('$9x - 6$', '$6x - 18$', '$9x - 18$', '$9x + 18$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $3 \cdot 3x + 3 \cdot (-6) = 9x - 18$.',
      23
    ),
    (
      'Simplifica $3(6x + 6)$.',
      'multiple_choice',
      jsonb_build_array('$18x + 6$', '$9x + 18$', '$18x - 18$', '$18x + 18$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $3 \cdot 6x + 3 \cdot (6) = 18x + 18$.',
      24
    ),
    (
      'Simplifica $4(4x - 2)$.',
      'multiple_choice',
      jsonb_build_array('$16x - 8$', '$16x - 2$', '$8x - 8$', '$16x + 8$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $4 \cdot 4x + 4 \cdot (-2) = 16x - 8$.',
      25
    ),
    (
      'Simplifica $5(2x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$10x - 9$', '$10x - 45$', '$7x - 45$', '$10x + 45$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $5 \cdot 2x + 5 \cdot (-9) = 10x - 45$.',
      26
    ),
    (
      'Simplifica $5(5x + 2)$.',
      'multiple_choice',
      jsonb_build_array('$25x + 2$', '$10x + 10$', '$25x + 10$', '$25x - 10$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $5 \cdot 5x + 5 \cdot (2) = 25x + 10$.',
      27
    ),
    (
      'Simplifica $6(3x - 6)$.',
      'multiple_choice',
      jsonb_build_array('$18x - 6$', '$9x - 36$', '$18x + 36$', '$18x - 36$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $6 \cdot 3x + 6 \cdot (-6) = 18x - 36$.',
      28
    ),
    (
      'Simplifica $6(6x + 6)$.',
      'multiple_choice',
      jsonb_build_array('$36x + 36$', '$36x + 6$', '$12x + 36$', '$36x - 36$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $6 \cdot 6x + 6 \cdot (6) = 36x + 36$.',
      29
    ),
    (
      'Simplifica $7(4x - 2)$.',
      'multiple_choice',
      jsonb_build_array('$28x - 2$', '$28x - 14$', '$11x - 14$', '$28x + 14$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $7 \cdot 4x + 7 \cdot (-2) = 28x - 14$.',
      30
    ),
    (
      'Simplifica $-2(3x - 1)$.',
      'multiple_choice',
      jsonb_build_array('$-6x + 2$', '$-6x - 2$', '$-6x + 1$', '$-5x + 2$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $2$: $-2(3x - 1) = -6x + 2$. Hay que cambiar el signo del segundo término porque $-2 \cdot (-1) = +2$.',
      31
    ),
    (
      'Simplifica $-2(5x - 6)$.',
      'multiple_choice',
      jsonb_build_array('$-10x - 12$', '$-10x + 12$', '$-10x + 6$', '$-7x + 12$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $2$: $-2(5x - 6) = -10x + 12$. Hay que cambiar el signo del segundo término porque $-2 \cdot (-6) = +12$.',
      32
    ),
    (
      'Simplifica $-3(3x - 2)$.',
      'multiple_choice',
      jsonb_build_array('$-9x - 6$', '$-9x + 2$', '$-9x + 6$', '$-6x + 6$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $3$: $-3(3x - 2) = -9x + 6$. Hay que cambiar el signo del segundo término porque $-3 \cdot (-2) = +6$.',
      33
    ),
    (
      'Simplifica $-3(6x - 8)$.',
      'multiple_choice',
      jsonb_build_array('$-18x - 24$', '$-18x + 8$', '$-9x + 24$', '$-18x + 24$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $3$: $-3(6x - 8) = -18x + 24$. Hay que cambiar el signo del segundo término porque $-3 \cdot (-8) = +24$.',
      34
    ),
    (
      'Simplifica $-4(4x - 4)$.',
      'multiple_choice',
      jsonb_build_array('$-16x + 16$', '$-16x - 16$', '$-16x + 4$', '$-8x + 16$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $4$: $-4(4x - 4) = -16x + 16$. Hay que cambiar el signo del segundo término porque $-4 \cdot (-4) = +16$.',
      35
    ),
    (
      'Simplifica $-5(2x - 1)$.',
      'multiple_choice',
      jsonb_build_array('$-10x - 5$', '$-10x + 5$', '$-10x + 1$', '$-7x + 5$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $5$: $-5(2x - 1) = -10x + 5$. Hay que cambiar el signo del segundo término porque $-5 \cdot (-1) = +5$.',
      36
    ),
    (
      'Simplifica $-5(5x - 6)$.',
      'multiple_choice',
      jsonb_build_array('$-25x - 30$', '$-25x + 6$', '$-25x + 30$', '$-10x + 30$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $5$: $-5(5x - 6) = -25x + 30$. Hay que cambiar el signo del segundo término porque $-5 \cdot (-6) = +30$.',
      37
    ),
    (
      'Simplifica $-6(3x - 2)$.',
      'multiple_choice',
      jsonb_build_array('$-18x - 12$', '$-18x + 2$', '$-9x + 12$', '$-18x + 12$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $6$: $-6(3x - 2) = -18x + 12$. Hay que cambiar el signo del segundo término porque $-6 \cdot (-2) = +12$.',
      38
    ),
    (
      'Simplifica $-6(6x - 8)$.',
      'multiple_choice',
      jsonb_build_array('$-36x + 48$', '$-36x - 48$', '$-36x + 8$', '$-12x + 48$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $6$: $-6(6x - 8) = -36x + 48$. Hay que cambiar el signo del segundo término porque $-6 \cdot (-8) = +48$.',
      39
    ),
    (
      'Simplifica $-7(4x - 4)$.',
      'multiple_choice',
      jsonb_build_array('$-28x - 28$', '$-28x + 28$', '$-28x + 4$', '$-11x + 28$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Distribuimos el signo negativo y el factor $7$: $-7(4x - 4) = -28x + 28$. Hay que cambiar el signo del segundo término porque $-7 \cdot (-4) = +28$.',
      40
    ),
    (
      'Simplifica $(x^{2} - 5x - 9) + (2x^{2} - 5x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$3x^{2} - 10x - 18$', '$3x^{2} - 10x$', '$3x^{2} - 10x - 9$', '$3x^{2} + 25x - 18$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+2=3$; el de $x$ es $-5 + (-5)=-10$; y el término constante es $-9 + (-9)=-18$. Resultado: $3x^{2} - 10x - 18$.',
      41
    ),
    (
      'Simplifica $(5x^{2} - 5x - 9) + (x^{2} - x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$6x^{2} - 6x$', '$6x^{2} - 6x - 18$', '$6x^{2} - 6x - 9$', '$6x^{2} + 5x - 18$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $5+1=6$; el de $x$ es $-5 + (-1)=-6$; y el término constante es $-9 + (-9)=-18$. Resultado: $6x^{2} - 6x - 18$.',
      42
    ),
    (
      'Simplifica $(4x^{2} - 4x - 9) + (x^{2} + 4x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$5x^{2}$', '$5x^{2} - 9$', '$5x^{2} - 18$', '$5x^{2} - 16x - 18$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $4+1=5$; el de $x$ es $-4 + 4=0$; y el término constante es $-9 + (-9)=-18$. Resultado: $5x^{2} - 18$.',
      43
    ),
    (
      'Simplifica $(x^{2} - 3x - 8) + (x^{2} - 3x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} - 6x + 1$', '$2x^{2} - 6x - 8$', '$2x^{2} + 9x - 17$', '$2x^{2} - 6x - 17$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + (-3)=-6$; y el término constante es $-8 + (-9)=-17$. Resultado: $2x^{2} - 6x - 17$.',
      44
    ),
    (
      'Simplifica $(x^{2} - 3x - 8) + (x^{2} + 2x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} - x - 17$', '$2x^{2} - x + 1$', '$2x^{2} - x - 8$', '$2x^{2} - 6x - 17$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + 2=-1$; y el término constante es $-8 + (-9)=-17$. Resultado: $2x^{2} - x - 17$.',
      45
    ),
    (
      'Simplifica $(x^{2} - 3x - 7) + (x^{2} - 5x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} - 8x + 2$', '$2x^{2} - 8x - 16$', '$2x^{2} - 8x - 7$', '$2x^{2} + 15x - 16$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + (-5)=-8$; y el término constante es $-7 + (-9)=-16$. Resultado: $2x^{2} - 8x - 16$.',
      46
    ),
    (
      'Simplifica $(x^{2} - 3x - 7) + (x^{2} - x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} - 4x + 2$', '$2x^{2} - 4x - 7$', '$2x^{2} - 4x - 16$', '$2x^{2} + 3x - 16$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + (-1)=-4$; y el término constante es $-7 + (-9)=-16$. Resultado: $2x^{2} - 4x - 16$.',
      47
    ),
    (
      'Simplifica $(x^{2} - 3x - 7) + (x^{2} + 4x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} + x + 2$', '$2x^{2} + x - 7$', '$2x^{2} - 12x - 16$', '$2x^{2} + x - 16$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + 4=1$; y el término constante es $-7 + (-9)=-16$. Resultado: $2x^{2} + x - 16$.',
      48
    ),
    (
      'Simplifica $(x^{2} - 3x - 6) + (x^{2} - 3x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} - 6x - 15$', '$2x^{2} - 6x + 3$', '$2x^{2} - 6x - 6$', '$2x^{2} + 9x - 15$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + (-3)=-6$; y el término constante es $-6 + (-9)=-15$. Resultado: $2x^{2} - 6x - 15$.',
      49
    ),
    (
      'Simplifica $(x^{2} - 3x - 6) + (x^{2} + 2x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$2x^{2} - x + 3$', '$2x^{2} - x - 15$', '$2x^{2} - x - 6$', '$2x^{2} - 6x - 15$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Sumamos los coeficientes de los términos semejantes. El coeficiente de $x^{2}$ es $1+1=2$; el de $x$ es $-3 + 2=-1$; y el término constante es $-6 + (-9)=-15$. Resultado: $2x^{2} - x - 15$.',
      50
    ),
    (
      'Simplifica $(x^{2} - 5x - 9) - (2x^{2} - 5x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$-x^{2}$', '$-x^{2} - 10x - 18$', '$-x^{2} - 18$', '$3x^{2} - 10x - 18$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-2=-1$; el de $x$ es $-5 - (-5)=0$; y el término constante es $-9 - (-9)=0$. Resultado: $-x^{2}$.',
      51
    ),
    (
      'Simplifica $(5x^{2} - 5x - 9) - (x^{2} - x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$4x^{2} - 6x - 18$', '$4x^{2} - 4x$', '$4x^{2} - 4x - 18$', '$6x^{2} - 6x - 18$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $5-1=4$; el de $x$ es $-5 - (-1)=-4$; y el término constante es $-9 - (-9)=0$. Resultado: $4x^{2} - 4x$.',
      52
    ),
    (
      'Simplifica $(4x^{2} - 4x - 9) - (x^{2} + 4x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$3x^{2} - 18$', '$3x^{2} - 8x - 18$', '$3x^{2} - 8x$', '$5x^{2} - 18$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $4-1=3$; el de $x$ es $-4 - 4=-8$; y el término constante es $-9 - (-9)=0$. Resultado: $3x^{2} - 8x$.',
      53
    ),
    (
      'Simplifica $(x^{2} - 3x - 8) - (x^{2} - 3x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$-6x - 17$', '$-17$', '$2x^{2} - 6x - 17$', '$1$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - (-3)=0$; y el término constante es $-8 - (-9)=1$. Resultado: $1$.',
      54
    ),
    (
      'Simplifica $(x^{2} - 3x - 8) - (x^{2} + 2x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$-5x + 1$', '$-x - 17$', '$-5x - 17$', '$2x^{2} - x - 17$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - 2=-5$; y el término constante es $-8 - (-9)=1$. Resultado: $-5x + 1$.',
      55
    ),
    (
      'Simplifica $(x^{2} - 3x - 7) - (x^{2} - 5x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$-8x - 16$', '$2x + 2$', '$2x - 16$', '$2x^{2} - 8x - 16$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - (-5)=2$; y el término constante es $-7 - (-9)=2$. Resultado: $2x + 2$.',
      56
    ),
    (
      'Simplifica $(x^{2} - 3x - 7) - (x^{2} - x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$-4x - 16$', '$-2x - 16$', '$-2x + 2$', '$2x^{2} - 4x - 16$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - (-1)=-2$; y el término constante es $-7 - (-9)=2$. Resultado: $-2x + 2$.',
      57
    ),
    (
      'Simplifica $(x^{2} - 3x - 7) - (x^{2} + 4x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$x - 16$', '$-7x - 16$', '$2x^{2} + x - 16$', '$-7x + 2$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - 4=-7$; y el término constante es $-7 - (-9)=2$. Resultado: $-7x + 2$.',
      58
    ),
    (
      'Simplifica $(x^{2} - 3x - 6) - (x^{2} - 3x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$3$', '$-6x - 15$', '$-15$', '$2x^{2} - 6x - 15$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - (-3)=0$; y el término constante es $-6 - (-9)=3$. Resultado: $3$.',
      59
    ),
    (
      'Simplifica $(x^{2} - 3x - 6) - (x^{2} + 2x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$-x - 15$', '$-5x + 3$', '$-5x - 15$', '$2x^{2} - x - 15$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Restamos cambiando el signo de cada término del segundo paréntesis. El coeficiente de $x^{2}$ es $1-1=0$; el de $x$ es $-3 - 2=-5$; y el término constante es $-6 - (-9)=3$. Resultado: $-5x + 3$.',
      60
    ),
    (
      'Simplifica $(2x)(3x)$.',
      'multiple_choice',
      jsonb_build_array('$6x^{2}$', '$5x^{2}$', '$6x^{1}$', '$-6x^{2}$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $2 \cdot 3 = 6$ y $x \cdot x = x^{1+1} = x^{2}$. Resultado: $6x^{2}$.',
      61
    ),
    (
      'Simplifica $(3x)(2x^{2})$.',
      'multiple_choice',
      jsonb_build_array('$5x^{3}$', '$6x^{3}$', '$6x^{2}$', '$-6x^{3}$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $3 \cdot 2 = 6$ y $x \cdot x^{2} = x^{1+2} = x^{3}$. Resultado: $6x^{3}$.',
      62
    ),
    (
      'Simplifica $(4x)(2x^{3})$.',
      'multiple_choice',
      jsonb_build_array('$6x^{4}$', '$8x^{3}$', '$8x^{4}$', '$-8x^{4}$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $4 \cdot 2 = 8$ y $x \cdot x^{3} = x^{1+3} = x^{4}$. Resultado: $8x^{4}$.',
      63
    ),
    (
      'Simplifica $(5x)(2x^{4})$.',
      'multiple_choice',
      jsonb_build_array('$7x^{5}$', '$10x^{4}$', '$-10x^{5}$', '$10x^{5}$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $5 \cdot 2 = 10$ y $x \cdot x^{4} = x^{1+4} = x^{5}$. Resultado: $10x^{5}$.',
      64
    ),
    (
      'Simplifica $(6x)(2x^{5})$.',
      'multiple_choice',
      jsonb_build_array('$12x^{6}$', '$8x^{6}$', '$12x^{5}$', '$-12x^{6}$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $6 \cdot 2 = 12$ y $x \cdot x^{5} = x^{1+5} = x^{6}$. Resultado: $12x^{6}$.',
      65
    ),
    (
      'Simplifica $(2x^{2})(3x^{3})$.',
      'multiple_choice',
      jsonb_build_array('$5x^{5}$', '$6x^{5}$', '$6x^{6}$', '$-6x^{5}$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $2 \cdot 3 = 6$ y $x^{2} \cdot x^{3} = x^{2+3} = x^{5}$. Resultado: $6x^{5}$.',
      66
    ),
    (
      'Simplifica $(3x^{2})(2x^{4})$.',
      'multiple_choice',
      jsonb_build_array('$5x^{6}$', '$6x^{8}$', '$6x^{6}$', '$-6x^{6}$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $3 \cdot 2 = 6$ y $x^{2} \cdot x^{4} = x^{2+4} = x^{6}$. Resultado: $6x^{6}$.',
      67
    ),
    (
      'Simplifica $(4x^{2})(2x^{5})$.',
      'multiple_choice',
      jsonb_build_array('$6x^{7}$', '$8x^{10}$', '$-8x^{7}$', '$8x^{7}$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $4 \cdot 2 = 8$ y $x^{2} \cdot x^{5} = x^{2+5} = x^{7}$. Resultado: $8x^{7}$.',
      68
    ),
    (
      'Simplifica $(5x^{3})(2x)$.',
      'multiple_choice',
      jsonb_build_array('$10x^{4}$', '$7x^{4}$', '$10x^{3}$', '$-10x^{4}$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $5 \cdot 2 = 10$ y $x^{3} \cdot x = x^{3+1} = x^{4}$. Resultado: $10x^{4}$.',
      69
    ),
    (
      'Simplifica $(6x^{3})(2x^{2})$.',
      'multiple_choice',
      jsonb_build_array('$8x^{5}$', '$12x^{5}$', '$12x^{6}$', '$-12x^{5}$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $6 \cdot 2 = 12$ y $x^{3} \cdot x^{2} = x^{3+2} = x^{5}$. Resultado: $12x^{5}$.',
      70
    ),
    (
      'Simplifica $(2x^{3})(3x^{4})$.',
      'multiple_choice',
      jsonb_build_array('$5x^{7}$', '$6x^{12}$', '$6x^{7}$', '$-6x^{7}$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $2 \cdot 3 = 6$ y $x^{3} \cdot x^{4} = x^{3+4} = x^{7}$. Resultado: $6x^{7}$.',
      71
    ),
    (
      'Simplifica $(3x^{3})(2x^{5})$.',
      'multiple_choice',
      jsonb_build_array('$5x^{8}$', '$6x^{15}$', '$-6x^{8}$', '$6x^{8}$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $3 \cdot 2 = 6$ y $x^{3} \cdot x^{5} = x^{3+5} = x^{8}$. Resultado: $6x^{8}$.',
      72
    ),
    (
      'Simplifica $(4x^{4})(2x)$.',
      'multiple_choice',
      jsonb_build_array('$8x^{5}$', '$6x^{5}$', '$8x^{4}$', '$-8x^{5}$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $4 \cdot 2 = 8$ y $x^{4} \cdot x = x^{4+1} = x^{5}$. Resultado: $8x^{5}$.',
      73
    ),
    (
      'Simplifica $(5x^{4})(2x^{2})$.',
      'multiple_choice',
      jsonb_build_array('$7x^{6}$', '$10x^{6}$', '$10x^{8}$', '$-10x^{6}$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $5 \cdot 2 = 10$ y $x^{4} \cdot x^{2} = x^{4+2} = x^{6}$. Resultado: $10x^{6}$.',
      74
    ),
    (
      'Simplifica $(6x^{4})(2x^{3})$.',
      'multiple_choice',
      jsonb_build_array('$8x^{7}$', '$12x^{12}$', '$12x^{7}$', '$-12x^{7}$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $6 \cdot 2 = 12$ y $x^{4} \cdot x^{3} = x^{4+3} = x^{7}$. Resultado: $12x^{7}$.',
      75
    ),
    (
      'Simplifica $(2x^{4})(3x^{5})$.',
      'multiple_choice',
      jsonb_build_array('$5x^{9}$', '$6x^{20}$', '$-6x^{9}$', '$6x^{9}$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $2 \cdot 3 = 6$ y $x^{4} \cdot x^{5} = x^{4+5} = x^{9}$. Resultado: $6x^{9}$.',
      76
    ),
    (
      'Simplifica $(3x^{5})(2x)$.',
      'multiple_choice',
      jsonb_build_array('$6x^{6}$', '$5x^{6}$', '$6x^{5}$', '$-6x^{6}$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $3 \cdot 2 = 6$ y $x^{5} \cdot x = x^{5+1} = x^{6}$. Resultado: $6x^{6}$.',
      77
    ),
    (
      'Simplifica $(4x^{5})(2x^{2})$.',
      'multiple_choice',
      jsonb_build_array('$6x^{7}$', '$8x^{7}$', '$8x^{10}$', '$-8x^{7}$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $4 \cdot 2 = 8$ y $x^{5} \cdot x^{2} = x^{5+2} = x^{7}$. Resultado: $8x^{7}$.',
      78
    ),
    (
      'Simplifica $(5x^{5})(2x^{3})$.',
      'multiple_choice',
      jsonb_build_array('$7x^{8}$', '$10x^{15}$', '$10x^{8}$', '$-10x^{8}$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $5 \cdot 2 = 10$ y $x^{5} \cdot x^{3} = x^{5+3} = x^{8}$. Resultado: $10x^{8}$.',
      79
    ),
    (
      'Simplifica $(6x^{5})(2x^{4})$.',
      'multiple_choice',
      jsonb_build_array('$8x^{9}$', '$12x^{20}$', '$-12x^{9}$', '$12x^{9}$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos los coeficientes y sumamos los exponentes: $6 \cdot 2 = 12$ y $x^{5} \cdot x^{4} = x^{5+4} = x^{9}$. Resultado: $12x^{9}$.',
      80
    ),
    (
      'Simplifica $(x - 9)(x - 8)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} - 17x + 72$', '$x^{2} + 72x - 17$', '$x^{2} - 17x - 72$', '$x^{2} - x + 72$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x - 9)(x - 8) = x^{2} + (-9 - 8)x + (-9)(-8) = x^{2} - 17x + 72$.',
      81
    ),
    (
      'Simplifica $(x - 8)(x + 6)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} - 48x - 2$', '$x^{2} - 2x - 48$', '$x^{2} - 2x + 48$', '$x^{2} - 14x - 48$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x - 8)(x + 6) = x^{2} + (-8 + 6)x + (-8)(6) = x^{2} - 2x - 48$.',
      82
    ),
    (
      'Simplifica $(x - 6)(x + 3)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} - 18x - 3$', '$x^{2} - 3x + 18$', '$x^{2} - 3x - 18$', '$x^{2} - 9x - 18$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x - 6)(x + 3) = x^{2} + (-6 + 3)x + (-6)(3) = x^{2} - 3x - 18$.',
      83
    ),
    (
      'Simplifica $(x - 4)(x - 2)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} + 8x - 6$', '$x^{2} - 6x - 8$', '$x^{2} - 2x + 8$', '$x^{2} - 6x + 8$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x - 4)(x - 2) = x^{2} + (-4 - 2)x + (-4)(-2) = x^{2} - 6x + 8$.',
      84
    ),
    (
      'Simplifica $(x - 2)(x - 6)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} - 8x + 12$', '$x^{2} + 12x - 8$', '$x^{2} - 8x - 12$', '$x^{2} + 4x + 12$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x - 2)(x - 6) = x^{2} + (-2 - 6)x + (-2)(-6) = x^{2} - 8x + 12$.',
      85
    ),
    (
      'Simplifica $(x + 1)(x - 9)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} - 9x - 8$', '$x^{2} - 8x - 9$', '$x^{2} - 8x + 9$', '$x^{2} + 10x - 9$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x + 1)(x - 9) = x^{2} + (1 - 9)x + (1)(-9) = x^{2} - 8x - 9$.',
      86
    ),
    (
      'Simplifica $(x + 2)(x + 6)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} + 12x + 8$', '$x^{2} + 8x - 12$', '$x^{2} + 8x + 12$', '$x^{2} - 4x + 12$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x + 2)(x + 6) = x^{2} + (2 + 6)x + (2)(6) = x^{2} + 8x + 12$.',
      87
    ),
    (
      'Simplifica $(x + 4)(x + 2)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} + 8x + 6$', '$x^{2} + 6x - 8$', '$x^{2} + 2x + 8$', '$x^{2} + 6x + 8$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x + 4)(x + 2) = x^{2} + (4 + 2)x + (4)(2) = x^{2} + 6x + 8$.',
      88
    ),
    (
      'Simplifica $(x + 6)(x - 3)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} + 3x - 18$', '$x^{2} - 18x + 3$', '$x^{2} + 3x + 18$', '$x^{2} + 9x - 18$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x + 6)(x - 3) = x^{2} + (6 - 3)x + (6)(-3) = x^{2} + 3x - 18$.',
      89
    ),
    (
      'Simplifica $(x + 8)(x - 6)$.',
      'multiple_choice',
      jsonb_build_array('$x^{2} - 48x + 2$', '$x^{2} + 2x - 48$', '$x^{2} + 2x + 48$', '$x^{2} + 14x - 48$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Aplicamos la propiedad distributiva: $(x + 8)(x - 6) = x^{2} + (8 - 6)x + (8)(-6) = x^{2} + 2x - 48$.',
      90
    ),
    (
      'Simplifica $(2x + 2)(2x + 3)$.',
      'multiple_choice',
      jsonb_build_array('$4x^{2} + 10x + 6$', '$4x^{2} + 10x - 6$', '$4x^{2} + 9x + 6$', '$4x^{2} + 6x + 10$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(2x)(2x) = 4x^{2}$, $(2x)(3) + (2)(2x) = (10)x$ y $(2)(3) = 6$. Resultado: $4x^{2} + 10x + 6$.',
      91
    ),
    (
      'Simplifica $(2x + 3)(4x + 3)$.',
      'multiple_choice',
      jsonb_build_array('$8x^{2} + 18x - 9$', '$8x^{2} + 18x + 9$', '$8x^{2} + 12x + 9$', '$8x^{2} + 9x + 18$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(2x)(4x) = 8x^{2}$, $(2x)(3) + (3)(4x) = (18)x$ y $(3)(3) = 9$. Resultado: $8x^{2} + 18x + 9$.',
      92
    ),
    (
      'Simplifica $(2x + 5)(2x + 5)$.',
      'multiple_choice',
      jsonb_build_array('$4x^{2} + 20x - 25$', '$4x^{2} + 14x + 25$', '$4x^{2} + 20x + 25$', '$4x^{2} + 25x + 20$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(2x)(2x) = 4x^{2}$, $(2x)(5) + (5)(2x) = (20)x$ y $(5)(5) = 25$. Resultado: $4x^{2} + 20x + 25$.',
      93
    ),
    (
      'Simplifica $(3x + 2)(5x + 2)$.',
      'multiple_choice',
      jsonb_build_array('$15x^{2} + 16x - 4$', '$15x^{2} + 12x + 4$', '$15x^{2} + 4x + 16$', '$15x^{2} + 16x + 4$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(3x)(5x) = 15x^{2}$, $(3x)(2) + (2)(5x) = (16)x$ y $(2)(2) = 4$. Resultado: $15x^{2} + 16x + 4$.',
      94
    ),
    (
      'Simplifica $(3x + 4)(3x + 4)$.',
      'multiple_choice',
      jsonb_build_array('$9x^{2} + 24x + 16$', '$9x^{2} + 24x - 16$', '$9x^{2} + 14x + 16$', '$9x^{2} + 16x + 24$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(3x)(3x) = 9x^{2}$, $(3x)(4) + (4)(3x) = (24)x$ y $(4)(4) = 16$. Resultado: $9x^{2} + 24x + 16$.',
      95
    ),
    (
      'Simplifica $(4x + 2)(2x + 2)$.',
      'multiple_choice',
      jsonb_build_array('$8x^{2} + 12x - 4$', '$8x^{2} + 12x + 4$', '$8x^{2} + 10x + 4$', '$8x^{2} + 4x + 12$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(4x)(2x) = 8x^{2}$, $(4x)(2) + (2)(2x) = (12)x$ y $(2)(2) = 4$. Resultado: $8x^{2} + 12x + 4$.',
      96
    ),
    (
      'Simplifica $(4x + 3)(4x + 3)$.',
      'multiple_choice',
      jsonb_build_array('$16x^{2} + 24x - 9$', '$16x^{2} + 14x + 9$', '$16x^{2} + 24x + 9$', '$16x^{2} + 9x + 24$'),
      2,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(4x)(4x) = 16x^{2}$, $(4x)(3) + (3)(4x) = (24)x$ y $(3)(3) = 9$. Resultado: $16x^{2} + 24x + 9$.',
      97
    ),
    (
      'Simplifica $(4x + 5)(2x + 5)$.',
      'multiple_choice',
      jsonb_build_array('$8x^{2} + 30x - 25$', '$8x^{2} + 16x + 25$', '$8x^{2} + 25x + 30$', '$8x^{2} + 30x + 25$'),
      3,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(4x)(2x) = 8x^{2}$, $(4x)(5) + (5)(2x) = (30)x$ y $(5)(5) = 25$. Resultado: $8x^{2} + 30x + 25$.',
      98
    ),
    (
      'Simplifica $(5x + 2)(5x + 2)$.',
      'multiple_choice',
      jsonb_build_array('$25x^{2} + 20x + 4$', '$25x^{2} + 20x - 4$', '$25x^{2} + 14x + 4$', '$25x^{2} + 4x + 20$'),
      0,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(5x)(5x) = 25x^{2}$, $(5x)(2) + (2)(5x) = (20)x$ y $(2)(2) = 4$. Resultado: $25x^{2} + 20x + 4$.',
      99
    ),
    (
      'Simplifica $(5x + 4)(3x + 4)$.',
      'multiple_choice',
      jsonb_build_array('$15x^{2} + 32x - 16$', '$15x^{2} + 32x + 16$', '$15x^{2} + 16x + 16$', '$15x^{2} + 16x + 32$'),
      1,
      null::numeric,
      0.000001::numeric,
      'Multiplicamos cada término del primer binomio por cada término del segundo: $(5x)(3x) = 15x^{2}$, $(5x)(4) + (4)(3x) = (32)x$ y $(4)(4) = 16$. Resultado: $15x^{2} + 32x + 16$.',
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
  select id from public.modules where slug = 'expresiones-algebraicas-100'
) as m
where not exists (
  select 1
  from public.exercises e
  where e.module_id = m.id
);

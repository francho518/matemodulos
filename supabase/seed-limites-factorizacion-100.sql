-- ============================================================
--  Matemódulos · Límites por factorización · 100 ejercicios
--
--  Requisitos:
--    1. Haber ejecutado schema.sql
--    2. Haber ejecutado migration-student-variants.sql
--
--  100 límites con respuesta numérica. Todas las funciones son racionales y la indeterminación se elimina exclusivamente factorizando. El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).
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
  'Límites por factorización · 100 ejercicios',
  'limites-factorizacion-100',
  '100 límites de funciones racionales con indeterminación 0/0 que se resuelven factorizando numerador y denominador para cancelar un factor común.',
  11,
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
      'Calcula $\lim_{x \to 1} \frac{x^{2} - 1}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 1 = (x - 1)(x + 1)$. Como $x \neq 1$ en el límite, cancelamos $x - 1$ y evaluamos: $\lim_{x \to 1} (x + 1) = 2$.',
      1
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{2} - 4}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 4 = (x - 2)(x + 2)$. Como $x \neq 2$ en el límite, cancelamos $x - 2$ y evaluamos: $\lim_{x \to 2} (x + 2) = 4$.',
      2
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{2} - 9}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 9 = (x - 3)(x + 3)$. Como $x \neq 3$ en el límite, cancelamos $x - 3$ y evaluamos: $\lim_{x \to 3} (x + 3) = 6$.',
      3
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{2} - 16}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 16 = (x - 4)(x + 4)$. Como $x \neq 4$ en el límite, cancelamos $x - 4$ y evaluamos: $\lim_{x \to 4} (x + 4) = 8$.',
      4
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{2} - 25}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      10::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 25 = (x - 5)(x + 5)$. Como $x \neq 5$ en el límite, cancelamos $x - 5$ y evaluamos: $\lim_{x \to 5} (x + 5) = 10$.',
      5
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 36}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 36 = (x - 6)(x + 6)$. Como $x \neq 6$ en el límite, cancelamos $x - 6$ y evaluamos: $\lim_{x \to 6} (x + 6) = 12$.',
      6
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{2} - 49}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      14::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 49 = (x - 7)(x + 7)$. Como $x \neq 7$ en el límite, cancelamos $x - 7$ y evaluamos: $\lim_{x \to 7} (x + 7) = 14$.',
      7
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{2} - 64}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      16::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 64 = (x - 8)(x + 8)$. Como $x \neq 8$ en el límite, cancelamos $x - 8$ y evaluamos: $\lim_{x \to 8} (x + 8) = 16$.',
      8
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{2} - 81}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      18::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 81 = (x - 9)(x + 9)$. Como $x \neq 9$ en el límite, cancelamos $x - 9$ y evaluamos: $\lim_{x \to 9} (x + 9) = 18$.',
      9
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{2} - 100}{x - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      20::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 100 = (x - 10)(x + 10)$. Como $x \neq 10$ en el límite, cancelamos $x - 10$ y evaluamos: $\lim_{x \to 10} (x + 10) = 20$.',
      10
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{2} - 4x + 3}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 3)(x - 1)$. Al cancelar $x - 3$ queda $\lim_{x \to 3} (x - 1) = 3 - 1 = 2$.',
      11
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{2} - 5x + 4}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 4)(x - 1)$. Al cancelar $x - 4$ queda $\lim_{x \to 4} (x - 1) = 4 - 1 = 3$.',
      12
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{2} - 7x + 10}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 5)(x - 2)$. Al cancelar $x - 5$ queda $\lim_{x \to 5} (x - 2) = 5 - 2 = 3$.',
      13
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{2} - 8x + 15}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 5)(x - 3)$. Al cancelar $x - 5$ queda $\lim_{x \to 5} (x - 3) = 5 - 3 = 2$.',
      14
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 8x + 12}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 6)(x - 2)$. Al cancelar $x - 6$ queda $\lim_{x \to 6} (x - 2) = 6 - 2 = 4$.',
      15
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 10x + 24}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 6)(x - 4)$. Al cancelar $x - 6$ queda $\lim_{x \to 6} (x - 4) = 6 - 4 = 2$.',
      16
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{2} - 10x + 21}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 7)(x - 3)$. Al cancelar $x - 7$ queda $\lim_{x \to 7} (x - 3) = 7 - 3 = 4$.',
      17
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{2} - 13x + 40}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 8)(x - 5)$. Al cancelar $x - 8$ queda $\lim_{x \to 8} (x - 5) = 8 - 5 = 3$.',
      18
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{2} - 11x + 18}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      7::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 9)(x - 2)$. Al cancelar $x - 9$ queda $\lim_{x \to 9} (x - 2) = 9 - 2 = 7$.',
      19
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{2} - 16x + 60}{x - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 10)(x - 6)$. Al cancelar $x - 10$ queda $\lim_{x \to 10} (x - 6) = 10 - 6 = 4$.',
      20
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{x^{3} - 1}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 1 = (x - 1)(x^{2} + 1x + 1)$. Cancelamos $x - 1$ y evaluamos en $x = 1$: $1 + 1 + 1 = 3$.',
      21
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{3} - 8}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 8 = (x - 2)(x^{2} + 2x + 4)$. Cancelamos $x - 2$ y evaluamos en $x = 2$: $4 + 4 + 4 = 12$.',
      22
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{3} - 27}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      27::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 27 = (x - 3)(x^{2} + 3x + 9)$. Cancelamos $x - 3$ y evaluamos en $x = 3$: $9 + 9 + 9 = 27$.',
      23
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{3} - 64}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      48::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 64 = (x - 4)(x^{2} + 4x + 16)$. Cancelamos $x - 4$ y evaluamos en $x = 4$: $16 + 16 + 16 = 48$.',
      24
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{3} - 125}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      75::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 125 = (x - 5)(x^{2} + 5x + 25)$. Cancelamos $x - 5$ y evaluamos en $x = 5$: $25 + 25 + 25 = 75$.',
      25
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{3} - 216}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      108::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 216 = (x - 6)(x^{2} + 6x + 36)$. Cancelamos $x - 6$ y evaluamos en $x = 6$: $36 + 36 + 36 = 108$.',
      26
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{3} - 343}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      147::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 343 = (x - 7)(x^{2} + 7x + 49)$. Cancelamos $x - 7$ y evaluamos en $x = 7$: $49 + 49 + 49 = 147$.',
      27
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{3} - 512}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      192::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 512 = (x - 8)(x^{2} + 8x + 64)$. Cancelamos $x - 8$ y evaluamos en $x = 8$: $64 + 64 + 64 = 192$.',
      28
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{3} - 729}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      243::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 729 = (x - 9)(x^{2} + 9x + 81)$. Cancelamos $x - 9$ y evaluamos en $x = 9$: $81 + 81 + 81 = 243$.',
      29
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{3} - 1000}{x - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      300::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 1000 = (x - 10)(x^{2} + 10x + 100)$. Cancelamos $x - 10$ y evaluamos en $x = 10$: $100 + 100 + 100 = 300$.',
      30
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{x^{3} - 1}{x^{2} - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      1.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 1 = (x - 1)(x^{2} + 1x + 1)$ y $x^{2} - 1 = (x - 1)(x + 1)$. Al cancelar $x - 1$ queda $\frac{x^{2} + 1x + 1}{x + 1}$. Evaluando en $x = 1$: $\frac{3}{2} = \frac{3}{2}$.',
      31
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{3} - 8}{x^{2} - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 8 = (x - 2)(x^{2} + 2x + 4)$ y $x^{2} - 4 = (x - 2)(x + 2)$. Al cancelar $x - 2$ queda $\frac{x^{2} + 2x + 4}{x + 2}$. Evaluando en $x = 2$: $\frac{12}{4} = 3$.',
      32
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{3} - 27}{x^{2} - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 27 = (x - 3)(x^{2} + 3x + 9)$ y $x^{2} - 9 = (x - 3)(x + 3)$. Al cancelar $x - 3$ queda $\frac{x^{2} + 3x + 9}{x + 3}$. Evaluando en $x = 3$: $\frac{27}{6} = \frac{9}{2}$.',
      33
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{3} - 64}{x^{2} - 16}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 64 = (x - 4)(x^{2} + 4x + 16)$ y $x^{2} - 16 = (x - 4)(x + 4)$. Al cancelar $x - 4$ queda $\frac{x^{2} + 4x + 16}{x + 4}$. Evaluando en $x = 4$: $\frac{48}{8} = 6$.',
      34
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{3} - 125}{x^{2} - 25}$.',
      'numeric',
      null::jsonb,
      null::integer,
      7.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 125 = (x - 5)(x^{2} + 5x + 25)$ y $x^{2} - 25 = (x - 5)(x + 5)$. Al cancelar $x - 5$ queda $\frac{x^{2} + 5x + 25}{x + 5}$. Evaluando en $x = 5$: $\frac{75}{10} = \frac{15}{2}$.',
      35
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{3} - 216}{x^{2} - 36}$.',
      'numeric',
      null::jsonb,
      null::integer,
      9::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 216 = (x - 6)(x^{2} + 6x + 36)$ y $x^{2} - 36 = (x - 6)(x + 6)$. Al cancelar $x - 6$ queda $\frac{x^{2} + 6x + 36}{x + 6}$. Evaluando en $x = 6$: $\frac{108}{12} = 9$.',
      36
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{3} - 343}{x^{2} - 49}$.',
      'numeric',
      null::jsonb,
      null::integer,
      10.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 343 = (x - 7)(x^{2} + 7x + 49)$ y $x^{2} - 49 = (x - 7)(x + 7)$. Al cancelar $x - 7$ queda $\frac{x^{2} + 7x + 49}{x + 7}$. Evaluando en $x = 7$: $\frac{147}{14} = \frac{21}{2}$.',
      37
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{3} - 512}{x^{2} - 64}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 512 = (x - 8)(x^{2} + 8x + 64)$ y $x^{2} - 64 = (x - 8)(x + 8)$. Al cancelar $x - 8$ queda $\frac{x^{2} + 8x + 64}{x + 8}$. Evaluando en $x = 8$: $\frac{192}{16} = 12$.',
      38
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{3} - 729}{x^{2} - 81}$.',
      'numeric',
      null::jsonb,
      null::integer,
      13.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 729 = (x - 9)(x^{2} + 9x + 81)$ y $x^{2} - 81 = (x - 9)(x + 9)$. Al cancelar $x - 9$ queda $\frac{x^{2} + 9x + 81}{x + 9}$. Evaluando en $x = 9$: $\frac{243}{18} = \frac{27}{2}$.',
      39
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{3} - 1000}{x^{2} - 100}$.',
      'numeric',
      null::jsonb,
      null::integer,
      15::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 1000 = (x - 10)(x^{2} + 10x + 100)$ y $x^{2} - 100 = (x - 10)(x + 10)$. Al cancelar $x - 10$ queda $\frac{x^{2} + 10x + 100}{x + 10}$. Evaluando en $x = 10$: $\frac{300}{20} = 15$.',
      40
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{2} - 4}{x^{2} - 3x + 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador es $(x - 2)(x + 2)$ y el denominador es $(x - 2)(x - 1)$. Cancelamos $x - 2$: $\lim_{x \to 2} \frac{x + 2}{x - 1} = \frac{4}{1} = 4$.',
      41
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{2} - 9}{x^{2} - 4x + 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'El numerador es $(x - 3)(x + 3)$ y el denominador es $(x - 3)(x - 1)$. Cancelamos $x - 3$: $\lim_{x \to 3} \frac{x + 3}{x - 1} = \frac{6}{2} = 3$.',
      42
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{2} - 9}{x^{2} - 5x + 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'El numerador es $(x - 3)(x + 3)$ y el denominador es $(x - 3)(x - 2)$. Cancelamos $x - 3$: $\lim_{x \to 3} \frac{x + 3}{x - 2} = \frac{6}{1} = 6$.',
      43
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{2} - 16}{x^{2} - 6x + 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador es $(x - 4)(x + 4)$ y el denominador es $(x - 4)(x - 2)$. Cancelamos $x - 4$: $\lim_{x \to 4} \frac{x + 4}{x - 2} = \frac{8}{2} = 4$.',
      44
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{2} - 16}{x^{2} - 7x + 12}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'El numerador es $(x - 4)(x + 4)$ y el denominador es $(x - 4)(x - 3)$. Cancelamos $x - 4$: $\lim_{x \to 4} \frac{x + 4}{x - 3} = \frac{8}{1} = 8$.',
      45
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{2} - 25}{x^{2} - 8x + 15}$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'El numerador es $(x - 5)(x + 5)$ y el denominador es $(x - 5)(x - 3)$. Cancelamos $x - 5$: $\lim_{x \to 5} \frac{x + 5}{x - 3} = \frac{10}{2} = 5$.',
      46
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 36}{x^{2} - 9x + 18}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador es $(x - 6)(x + 6)$ y el denominador es $(x - 6)(x - 3)$. Cancelamos $x - 6$: $\lim_{x \to 6} \frac{x + 6}{x - 3} = \frac{12}{3} = 4$.',
      47
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 36}{x^{2} - 10x + 24}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'El numerador es $(x - 6)(x + 6)$ y el denominador es $(x - 6)(x - 4)$. Cancelamos $x - 6$: $\lim_{x \to 6} \frac{x + 6}{x - 4} = \frac{12}{2} = 6$.',
      48
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 36}{x^{2} - 11x + 30}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'El numerador es $(x - 6)(x + 6)$ y el denominador es $(x - 6)(x - 5)$. Cancelamos $x - 6$: $\lim_{x \to 6} \frac{x + 6}{x - 5} = \frac{12}{1} = 12$.',
      49
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{2} - 64}{x^{2} - 12x + 32}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador es $(x - 8)(x + 8)$ y el denominador es $(x - 8)(x - 4)$. Cancelamos $x - 8$: $\lim_{x \to 8} \frac{x + 8}{x - 4} = \frac{16}{4} = 4$.',
      50
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{2x^{2} - 2}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Factorizamos $2x^{2} - 2 = 2(x - 1)(x + 1)$. Cancelamos $x - 1$: $\lim_{x \to 1} 2(x + 1) = 2 \cdot 2 = 4$.',
      51
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{2x^{2} - 18}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Factorizamos $2x^{2} - 18 = 2(x - 3)(x + 3)$. Cancelamos $x - 3$: $\lim_{x \to 3} 2(x + 3) = 2 \cdot 6 = 12$.',
      52
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{3x^{2} - 3}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'Factorizamos $3x^{2} - 3 = 3(x - 1)(x + 1)$. Cancelamos $x - 1$: $\lim_{x \to 1} 3(x + 1) = 3 \cdot 2 = 6$.',
      53
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{3x^{2} - 12}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Factorizamos $3x^{2} - 12 = 3(x - 2)(x + 2)$. Cancelamos $x - 2$: $\lim_{x \to 2} 3(x + 2) = 3 \cdot 4 = 12$.',
      54
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{3x^{2} - 48}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      24::numeric,
      0.000001::numeric,
      'Factorizamos $3x^{2} - 48 = 3(x - 4)(x + 4)$. Cancelamos $x - 4$: $\lim_{x \to 4} 3(x + 4) = 3 \cdot 8 = 24$.',
      55
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{4x^{2} - 4}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Factorizamos $4x^{2} - 4 = 4(x - 1)(x + 1)$. Cancelamos $x - 1$: $\lim_{x \to 1} 4(x + 1) = 4 \cdot 2 = 8$.',
      56
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{4x^{2} - 16}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      16::numeric,
      0.000001::numeric,
      'Factorizamos $4x^{2} - 16 = 4(x - 2)(x + 2)$. Cancelamos $x - 2$: $\lim_{x \to 2} 4(x + 2) = 4 \cdot 4 = 16$.',
      57
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{4x^{2} - 100}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      40::numeric,
      0.000001::numeric,
      'Factorizamos $4x^{2} - 100 = 4(x - 5)(x + 5)$. Cancelamos $x - 5$: $\lim_{x \to 5} 4(x + 5) = 4 \cdot 10 = 40$.',
      58
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{5x^{2} - 5}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      10::numeric,
      0.000001::numeric,
      'Factorizamos $5x^{2} - 5 = 5(x - 1)(x + 1)$. Cancelamos $x - 1$: $\lim_{x \to 1} 5(x + 1) = 5 \cdot 2 = 10$.',
      59
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{5x^{2} - 45}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      30::numeric,
      0.000001::numeric,
      'Factorizamos $5x^{2} - 45 = 5(x - 3)(x + 3)$. Cancelamos $x - 3$: $\lim_{x \to 3} 5(x + 3) = 5 \cdot 6 = 30$.',
      60
    ),
    (
      'Calcula $\lim_{x \to -1} \frac{x^{3} + 1}{x + 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 1 = (x + 1)(x^{2} - 1x + 1)$. Cancelamos $x + 1$ y evaluamos en $x = -1$: $1 + 1 + 1 = 3$.',
      61
    ),
    (
      'Calcula $\lim_{x \to -2} \frac{x^{3} + 8}{x + 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 8 = (x + 2)(x^{2} - 2x + 4)$. Cancelamos $x + 2$ y evaluamos en $x = -2$: $4 + 4 + 4 = 12$.',
      62
    ),
    (
      'Calcula $\lim_{x \to -3} \frac{x^{3} + 27}{x + 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      27::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 27 = (x + 3)(x^{2} - 3x + 9)$. Cancelamos $x + 3$ y evaluamos en $x = -3$: $9 + 9 + 9 = 27$.',
      63
    ),
    (
      'Calcula $\lim_{x \to -4} \frac{x^{3} + 64}{x + 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      48::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 64 = (x + 4)(x^{2} - 4x + 16)$. Cancelamos $x + 4$ y evaluamos en $x = -4$: $16 + 16 + 16 = 48$.',
      64
    ),
    (
      'Calcula $\lim_{x \to -5} \frac{x^{3} + 125}{x + 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      75::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 125 = (x + 5)(x^{2} - 5x + 25)$. Cancelamos $x + 5$ y evaluamos en $x = -5$: $25 + 25 + 25 = 75$.',
      65
    ),
    (
      'Calcula $\lim_{x \to -6} \frac{x^{3} + 216}{x + 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      108::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 216 = (x + 6)(x^{2} - 6x + 36)$. Cancelamos $x + 6$ y evaluamos en $x = -6$: $36 + 36 + 36 = 108$.',
      66
    ),
    (
      'Calcula $\lim_{x \to -7} \frac{x^{3} + 343}{x + 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      147::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 343 = (x + 7)(x^{2} - 7x + 49)$. Cancelamos $x + 7$ y evaluamos en $x = -7$: $49 + 49 + 49 = 147$.',
      67
    ),
    (
      'Calcula $\lim_{x \to -8} \frac{x^{3} + 512}{x + 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      192::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 512 = (x + 8)(x^{2} - 8x + 64)$. Cancelamos $x + 8$ y evaluamos en $x = -8$: $64 + 64 + 64 = 192$.',
      68
    ),
    (
      'Calcula $\lim_{x \to -9} \frac{x^{3} + 729}{x + 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      243::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 729 = (x + 9)(x^{2} - 9x + 81)$. Cancelamos $x + 9$ y evaluamos en $x = -9$: $81 + 81 + 81 = 243$.',
      69
    ),
    (
      'Calcula $\lim_{x \to -10} \frac{x^{3} + 1000}{x + 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      300::numeric,
      0.000001::numeric,
      'Usamos la suma de cubos: $x^{3} + 1000 = (x + 10)(x^{2} - 10x + 100)$. Cancelamos $x + 10$ y evaluamos en $x = -10$: $100 + 100 + 100 = 300$.',
      70
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{3} - 4x}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 4x = x(x - 2)(x + 2)$. Cancelamos $x - 2$ y evaluamos en $x = 2$: $2 \cdot 4 = 8$.',
      71
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{3} - 9x}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      18::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 9x = x(x - 3)(x + 3)$. Cancelamos $x - 3$ y evaluamos en $x = 3$: $3 \cdot 6 = 18$.',
      72
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{3} - 16x}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      32::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 16x = x(x - 4)(x + 4)$. Cancelamos $x - 4$ y evaluamos en $x = 4$: $4 \cdot 8 = 32$.',
      73
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{3} - 25x}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      50::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 25x = x(x - 5)(x + 5)$. Cancelamos $x - 5$ y evaluamos en $x = 5$: $5 \cdot 10 = 50$.',
      74
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{3} - 36x}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      72::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 36x = x(x - 6)(x + 6)$. Cancelamos $x - 6$ y evaluamos en $x = 6$: $6 \cdot 12 = 72$.',
      75
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{3} - 49x}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      98::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 49x = x(x - 7)(x + 7)$. Cancelamos $x - 7$ y evaluamos en $x = 7$: $7 \cdot 14 = 98$.',
      76
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{3} - 64x}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      128::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 64x = x(x - 8)(x + 8)$. Cancelamos $x - 8$ y evaluamos en $x = 8$: $8 \cdot 16 = 128$.',
      77
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{3} - 81x}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      162::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 81x = x(x - 9)(x + 9)$. Cancelamos $x - 9$ y evaluamos en $x = 9$: $9 \cdot 18 = 162$.',
      78
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{3} - 100x}{x - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      200::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 100x = x(x - 10)(x + 10)$. Cancelamos $x - 10$ y evaluamos en $x = 10$: $10 \cdot 20 = 200$.',
      79
    ),
    (
      'Calcula $\lim_{x \to 11} \frac{x^{3} - 121x}{x - 11}$.',
      'numeric',
      null::jsonb,
      null::integer,
      242::numeric,
      0.000001::numeric,
      'Extraemos factor común: $x^{3} - 121x = x(x - 11)(x + 11)$. Cancelamos $x - 11$ y evaluamos en $x = 11$: $11 \cdot 22 = 242$.',
      80
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{2x^{2} - 6x + 4}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'El numerador es $2(x - 2)(x - 1) = 2x^{2} - 6x + 4$. Cancelamos $x - 2$ y evaluamos: $2(2 - 1) = 2$.',
      81
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{2x^{2} - 10x + 8}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'El numerador es $2(x - 4)(x - 1) = 2x^{2} - 10x + 8$. Cancelamos $x - 4$ y evaluamos: $2(4 - 1) = 6$.',
      82
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{3x^{2} - 9x + 6}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      3::numeric,
      0.000001::numeric,
      'El numerador es $3(x - 2)(x - 1) = 3x^{2} - 9x + 6$. Cancelamos $x - 2$ y evaluamos: $3(2 - 1) = 3$.',
      83
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{3x^{2} - 21x + 30}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      9::numeric,
      0.000001::numeric,
      'El numerador es $3(x - 5)(x - 2) = 3x^{2} - 21x + 30$. Cancelamos $x - 5$ y evaluamos: $3(5 - 2) = 9$.',
      84
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{4x^{2} - 16x + 12}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'El numerador es $4(x - 3)(x - 1) = 4x^{2} - 16x + 12$. Cancelamos $x - 3$ y evaluamos: $4(3 - 1) = 8$.',
      85
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{5x^{2} - 15x + 10}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'El numerador es $5(x - 2)(x - 1) = 5x^{2} - 15x + 10$. Cancelamos $x - 2$ y evaluamos: $5(2 - 1) = 5$.',
      86
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{5x^{2} - 30x + 40}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      10::numeric,
      0.000001::numeric,
      'El numerador es $5(x - 4)(x - 2) = 5x^{2} - 30x + 40$. Cancelamos $x - 4$ y evaluamos: $5(4 - 2) = 10$.',
      87
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{6x^{2} - 24x + 18}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'El numerador es $6(x - 3)(x - 1) = 6x^{2} - 24x + 18$. Cancelamos $x - 3$ y evaluamos: $6(3 - 1) = 12$.',
      88
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{6x^{2} - 42x + 60}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      18::numeric,
      0.000001::numeric,
      'El numerador es $6(x - 5)(x - 2) = 6x^{2} - 42x + 60$. Cancelamos $x - 5$ y evaluamos: $6(5 - 2) = 18$.',
      89
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{2x^{2} - 16x + 30}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'El numerador es $2(x - 5)(x - 3) = 2x^{2} - 16x + 30$. Cancelamos $x - 5$ y evaluamos: $2(5 - 3) = 4$.',
      90
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{x^{4} - 1}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 1 = (x - 1)(x^{3} + 1x^{2} + 1x + 1)$. Cancelamos $x - 1$ y evaluamos en $x = 1$: $1 + 1 + 1 + 1 = 4$.',
      91
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{4} - 16}{x - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      32::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 16 = (x - 2)(x^{3} + 2x^{2} + 4x + 8)$. Cancelamos $x - 2$ y evaluamos en $x = 2$: $8 + 8 + 8 + 8 = 32$.',
      92
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{4} - 81}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      108::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 81 = (x - 3)(x^{3} + 3x^{2} + 9x + 27)$. Cancelamos $x - 3$ y evaluamos en $x = 3$: $27 + 27 + 27 + 27 = 108$.',
      93
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{4} - 256}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      256::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 256 = (x - 4)(x^{3} + 4x^{2} + 16x + 64)$. Cancelamos $x - 4$ y evaluamos en $x = 4$: $64 + 64 + 64 + 64 = 256$.',
      94
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{4} - 625}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      500::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 625 = (x - 5)(x^{3} + 5x^{2} + 25x + 125)$. Cancelamos $x - 5$ y evaluamos en $x = 5$: $125 + 125 + 125 + 125 = 500$.',
      95
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{4} - 1296}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      864::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 1296 = (x - 6)(x^{3} + 6x^{2} + 36x + 216)$. Cancelamos $x - 6$ y evaluamos en $x = 6$: $216 + 216 + 216 + 216 = 864$.',
      96
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{4} - 2401}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      1372::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 2401 = (x - 7)(x^{3} + 7x^{2} + 49x + 343)$. Cancelamos $x - 7$ y evaluamos en $x = 7$: $343 + 343 + 343 + 343 = 1372$.',
      97
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{4} - 4096}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2048::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 4096 = (x - 8)(x^{3} + 8x^{2} + 64x + 512)$. Cancelamos $x - 8$ y evaluamos en $x = 8$: $512 + 512 + 512 + 512 = 2048$.',
      98
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{4} - 6561}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2916::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 6561 = (x - 9)(x^{3} + 9x^{2} + 81x + 729)$. Cancelamos $x - 9$ y evaluamos en $x = 9$: $729 + 729 + 729 + 729 = 2916$.',
      99
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{4} - 10000}{x - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4000::numeric,
      0.000001::numeric,
      'Factorizamos $x^{4} - 10000 = (x - 10)(x^{3} + 10x^{2} + 100x + 1000)$. Cancelamos $x - 10$ y evaluamos en $x = 10$: $1000 + 1000 + 1000 + 1000 = 4000$.',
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
  select id from public.modules where slug = 'limites-factorizacion-100'
) as m
where not exists (
  select 1
  from public.exercises e
  where e.module_id = m.id
);

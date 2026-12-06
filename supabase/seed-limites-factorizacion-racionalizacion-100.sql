-- ============================================================
--  Matemódulos · Límites por factorización y racionalización · 100 ejercicios
--
--  Requisitos:
--    1. Haber ejecutado schema.sql
--    2. Haber ejecutado migration-student-variants.sql
--
--  100 límites con respuesta numérica: 50 se resuelven factorizando y 50 requieren racionalizar (algunos combinan ambas técnicas). El módulo entrega el banco completo a cada estudiante (randomize_exercises = false y exercises_per_student = 0).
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
  'Límites por factorización y racionalización · 100 ejercicios',
  'limites-factorizacion-racionalizacion-100',
  '100 límites que combinan factorización y racionalización: funciones racionales con indeterminación 0/0 y expresiones con raíces cuadradas resueltas con el conjugado.',
  12,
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
      'Calcula $\lim_{x \to 11} \frac{x^{2} - 121}{x - 11}$.',
      'numeric',
      null::jsonb,
      null::integer,
      22::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 121 = (x - 11)(x + 11)$. Cancelamos $x - 11$ y evaluamos: $\lim_{x \to 11} (x + 11) = 22$.',
      1
    ),
    (
      'Calcula $\lim_{x \to 12} \frac{x^{2} - 144}{x - 12}$.',
      'numeric',
      null::jsonb,
      null::integer,
      24::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 144 = (x - 12)(x + 12)$. Cancelamos $x - 12$ y evaluamos: $\lim_{x \to 12} (x + 12) = 24$.',
      2
    ),
    (
      'Calcula $\lim_{x \to 13} \frac{x^{2} - 169}{x - 13}$.',
      'numeric',
      null::jsonb,
      null::integer,
      26::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 169 = (x - 13)(x + 13)$. Cancelamos $x - 13$ y evaluamos: $\lim_{x \to 13} (x + 13) = 26$.',
      3
    ),
    (
      'Calcula $\lim_{x \to 14} \frac{x^{2} - 196}{x - 14}$.',
      'numeric',
      null::jsonb,
      null::integer,
      28::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 196 = (x - 14)(x + 14)$. Cancelamos $x - 14$ y evaluamos: $\lim_{x \to 14} (x + 14) = 28$.',
      4
    ),
    (
      'Calcula $\lim_{x \to 15} \frac{x^{2} - 225}{x - 15}$.',
      'numeric',
      null::jsonb,
      null::integer,
      30::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 225 = (x - 15)(x + 15)$. Cancelamos $x - 15$ y evaluamos: $\lim_{x \to 15} (x + 15) = 30$.',
      5
    ),
    (
      'Calcula $\lim_{x \to 16} \frac{x^{2} - 256}{x - 16}$.',
      'numeric',
      null::jsonb,
      null::integer,
      32::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 256 = (x - 16)(x + 16)$. Cancelamos $x - 16$ y evaluamos: $\lim_{x \to 16} (x + 16) = 32$.',
      6
    ),
    (
      'Calcula $\lim_{x \to 17} \frac{x^{2} - 289}{x - 17}$.',
      'numeric',
      null::jsonb,
      null::integer,
      34::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 289 = (x - 17)(x + 17)$. Cancelamos $x - 17$ y evaluamos: $\lim_{x \to 17} (x + 17) = 34$.',
      7
    ),
    (
      'Calcula $\lim_{x \to 18} \frac{x^{2} - 324}{x - 18}$.',
      'numeric',
      null::jsonb,
      null::integer,
      36::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 324 = (x - 18)(x + 18)$. Cancelamos $x - 18$ y evaluamos: $\lim_{x \to 18} (x + 18) = 36$.',
      8
    ),
    (
      'Calcula $\lim_{x \to 19} \frac{x^{2} - 361}{x - 19}$.',
      'numeric',
      null::jsonb,
      null::integer,
      38::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 361 = (x - 19)(x + 19)$. Cancelamos $x - 19$ y evaluamos: $\lim_{x \to 19} (x + 19) = 38$.',
      9
    ),
    (
      'Calcula $\lim_{x \to 20} \frac{x^{2} - 400}{x - 20}$.',
      'numeric',
      null::jsonb,
      null::integer,
      40::numeric,
      0.000001::numeric,
      'Factorizamos la diferencia de cuadrados: $x^{2} - 400 = (x - 20)(x + 20)$. Cancelamos $x - 20$ y evaluamos: $\lim_{x \to 20} (x + 20) = 40$.',
      10
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{2} - 7x + 6}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 6)(x - 1)$. Al cancelar $x - 6$ queda $\lim_{x \to 6} (x - 1) = 6 - 1 = 5$.',
      11
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{2} - 9x + 14}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 7)(x - 2)$. Al cancelar $x - 7$ queda $\lim_{x \to 7} (x - 2) = 7 - 2 = 5$.',
      12
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{2} - 11x + 24}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 8)(x - 3)$. Al cancelar $x - 8$ queda $\lim_{x \to 8} (x - 3) = 8 - 3 = 5$.',
      13
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{2} - 13x + 36}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      5::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 9)(x - 4)$. Al cancelar $x - 9$ queda $\lim_{x \to 9} (x - 4) = 9 - 4 = 5$.',
      14
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{2} - 11x + 10}{x - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      9::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 10)(x - 1)$. Al cancelar $x - 10$ queda $\lim_{x \to 10} (x - 1) = 10 - 1 = 9$.',
      15
    ),
    (
      'Calcula $\lim_{x \to 11} \frac{x^{2} - 14x + 33}{x - 11}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 11)(x - 3)$. Al cancelar $x - 11$ queda $\lim_{x \to 11} (x - 3) = 11 - 3 = 8$.',
      16
    ),
    (
      'Calcula $\lim_{x \to 12} \frac{x^{2} - 17x + 60}{x - 12}$.',
      'numeric',
      null::jsonb,
      null::integer,
      7::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 12)(x - 5)$. Al cancelar $x - 12$ queda $\lim_{x \to 12} (x - 5) = 12 - 5 = 7$.',
      17
    ),
    (
      'Calcula $\lim_{x \to 13} \frac{x^{2} - 15x + 26}{x - 13}$.',
      'numeric',
      null::jsonb,
      null::integer,
      11::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 13)(x - 2)$. Al cancelar $x - 13$ queda $\lim_{x \to 13} (x - 2) = 13 - 2 = 11$.',
      18
    ),
    (
      'Calcula $\lim_{x \to 14} \frac{x^{2} - 20x + 84}{x - 14}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 14)(x - 6)$. Al cancelar $x - 14$ queda $\lim_{x \to 14} (x - 6) = 14 - 6 = 8$.',
      19
    ),
    (
      'Calcula $\lim_{x \to 15} \frac{x^{2} - 19x + 60}{x - 15}$.',
      'numeric',
      null::jsonb,
      null::integer,
      11::numeric,
      0.000001::numeric,
      'El numerador se factoriza como $(x - 15)(x - 4)$. Al cancelar $x - 15$ queda $\lim_{x \to 15} (x - 4) = 15 - 4 = 11$.',
      20
    ),
    (
      'Calcula $\lim_{x \to 11} \frac{x^{3} - 1331}{x - 11}$.',
      'numeric',
      null::jsonb,
      null::integer,
      363::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 1331 = (x - 11)(x^{2} + 11x + 121)$. Cancelamos $x - 11$ y evaluamos en $x = 11$: $121 + 121 + 121 = 363$.',
      21
    ),
    (
      'Calcula $\lim_{x \to 12} \frac{x^{3} - 1728}{x - 12}$.',
      'numeric',
      null::jsonb,
      null::integer,
      432::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 1728 = (x - 12)(x^{2} + 12x + 144)$. Cancelamos $x - 12$ y evaluamos en $x = 12$: $144 + 144 + 144 = 432$.',
      22
    ),
    (
      'Calcula $\lim_{x \to 13} \frac{x^{3} - 2197}{x - 13}$.',
      'numeric',
      null::jsonb,
      null::integer,
      507::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 2197 = (x - 13)(x^{2} + 13x + 169)$. Cancelamos $x - 13$ y evaluamos en $x = 13$: $169 + 169 + 169 = 507$.',
      23
    ),
    (
      'Calcula $\lim_{x \to 14} \frac{x^{3} - 2744}{x - 14}$.',
      'numeric',
      null::jsonb,
      null::integer,
      588::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 2744 = (x - 14)(x^{2} + 14x + 196)$. Cancelamos $x - 14$ y evaluamos en $x = 14$: $196 + 196 + 196 = 588$.',
      24
    ),
    (
      'Calcula $\lim_{x \to 15} \frac{x^{3} - 3375}{x - 15}$.',
      'numeric',
      null::jsonb,
      null::integer,
      675::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 3375 = (x - 15)(x^{2} + 15x + 225)$. Cancelamos $x - 15$ y evaluamos en $x = 15$: $225 + 225 + 225 = 675$.',
      25
    ),
    (
      'Calcula $\lim_{x \to 16} \frac{x^{3} - 4096}{x - 16}$.',
      'numeric',
      null::jsonb,
      null::integer,
      768::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 4096 = (x - 16)(x^{2} + 16x + 256)$. Cancelamos $x - 16$ y evaluamos en $x = 16$: $256 + 256 + 256 = 768$.',
      26
    ),
    (
      'Calcula $\lim_{x \to 17} \frac{x^{3} - 4913}{x - 17}$.',
      'numeric',
      null::jsonb,
      null::integer,
      867::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 4913 = (x - 17)(x^{2} + 17x + 289)$. Cancelamos $x - 17$ y evaluamos en $x = 17$: $289 + 289 + 289 = 867$.',
      27
    ),
    (
      'Calcula $\lim_{x \to 18} \frac{x^{3} - 5832}{x - 18}$.',
      'numeric',
      null::jsonb,
      null::integer,
      972::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 5832 = (x - 18)(x^{2} + 18x + 324)$. Cancelamos $x - 18$ y evaluamos en $x = 18$: $324 + 324 + 324 = 972$.',
      28
    ),
    (
      'Calcula $\lim_{x \to 19} \frac{x^{3} - 6859}{x - 19}$.',
      'numeric',
      null::jsonb,
      null::integer,
      1083::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 6859 = (x - 19)(x^{2} + 19x + 361)$. Cancelamos $x - 19$ y evaluamos en $x = 19$: $361 + 361 + 361 = 1083$.',
      29
    ),
    (
      'Calcula $\lim_{x \to 20} \frac{x^{3} - 8000}{x - 20}$.',
      'numeric',
      null::jsonb,
      null::integer,
      1200::numeric,
      0.000001::numeric,
      'Usamos la diferencia de cubos: $x^{3} - 8000 = (x - 20)(x^{2} + 20x + 400)$. Cancelamos $x - 20$ y evaluamos en $x = 20$: $400 + 400 + 400 = 1200$.',
      30
    ),
    (
      'Calcula $\lim_{x \to 11} \frac{x^{3} - 1331}{x^{2} - 121}$.',
      'numeric',
      null::jsonb,
      null::integer,
      16.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 1331 = (x - 11)(x^{2} + 11x + 121)$ y $x^{2} - 121 = (x - 11)(x + 11)$. Cancelamos $x - 11$ y evaluamos en $x = 11$: $\frac{363}{22} = \frac{33}{2}$.',
      31
    ),
    (
      'Calcula $\lim_{x \to 12} \frac{x^{3} - 1728}{x^{2} - 144}$.',
      'numeric',
      null::jsonb,
      null::integer,
      18::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 1728 = (x - 12)(x^{2} + 12x + 144)$ y $x^{2} - 144 = (x - 12)(x + 12)$. Cancelamos $x - 12$ y evaluamos en $x = 12$: $\frac{432}{24} = 18$.',
      32
    ),
    (
      'Calcula $\lim_{x \to 13} \frac{x^{3} - 2197}{x^{2} - 169}$.',
      'numeric',
      null::jsonb,
      null::integer,
      19.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 2197 = (x - 13)(x^{2} + 13x + 169)$ y $x^{2} - 169 = (x - 13)(x + 13)$. Cancelamos $x - 13$ y evaluamos en $x = 13$: $\frac{507}{26} = \frac{39}{2}$.',
      33
    ),
    (
      'Calcula $\lim_{x \to 14} \frac{x^{3} - 2744}{x^{2} - 196}$.',
      'numeric',
      null::jsonb,
      null::integer,
      21::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 2744 = (x - 14)(x^{2} + 14x + 196)$ y $x^{2} - 196 = (x - 14)(x + 14)$. Cancelamos $x - 14$ y evaluamos en $x = 14$: $\frac{588}{28} = 21$.',
      34
    ),
    (
      'Calcula $\lim_{x \to 15} \frac{x^{3} - 3375}{x^{2} - 225}$.',
      'numeric',
      null::jsonb,
      null::integer,
      22.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 3375 = (x - 15)(x^{2} + 15x + 225)$ y $x^{2} - 225 = (x - 15)(x + 15)$. Cancelamos $x - 15$ y evaluamos en $x = 15$: $\frac{675}{30} = \frac{45}{2}$.',
      35
    ),
    (
      'Calcula $\lim_{x \to 16} \frac{x^{3} - 4096}{x^{2} - 256}$.',
      'numeric',
      null::jsonb,
      null::integer,
      24::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 4096 = (x - 16)(x^{2} + 16x + 256)$ y $x^{2} - 256 = (x - 16)(x + 16)$. Cancelamos $x - 16$ y evaluamos en $x = 16$: $\frac{768}{32} = 24$.',
      36
    ),
    (
      'Calcula $\lim_{x \to 17} \frac{x^{3} - 4913}{x^{2} - 289}$.',
      'numeric',
      null::jsonb,
      null::integer,
      25.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 4913 = (x - 17)(x^{2} + 17x + 289)$ y $x^{2} - 289 = (x - 17)(x + 17)$. Cancelamos $x - 17$ y evaluamos en $x = 17$: $\frac{867}{34} = \frac{51}{2}$.',
      37
    ),
    (
      'Calcula $\lim_{x \to 18} \frac{x^{3} - 5832}{x^{2} - 324}$.',
      'numeric',
      null::jsonb,
      null::integer,
      27::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 5832 = (x - 18)(x^{2} + 18x + 324)$ y $x^{2} - 324 = (x - 18)(x + 18)$. Cancelamos $x - 18$ y evaluamos en $x = 18$: $\frac{972}{36} = 27$.',
      38
    ),
    (
      'Calcula $\lim_{x \to 19} \frac{x^{3} - 6859}{x^{2} - 361}$.',
      'numeric',
      null::jsonb,
      null::integer,
      28.5::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 6859 = (x - 19)(x^{2} + 19x + 361)$ y $x^{2} - 361 = (x - 19)(x + 19)$. Cancelamos $x - 19$ y evaluamos en $x = 19$: $\frac{1083}{38} = \frac{57}{2}$.',
      39
    ),
    (
      'Calcula $\lim_{x \to 20} \frac{x^{3} - 8000}{x^{2} - 400}$.',
      'numeric',
      null::jsonb,
      null::integer,
      30::numeric,
      0.000001::numeric,
      'Factorizamos numerador y denominador: $x^{3} - 8000 = (x - 20)(x^{2} + 20x + 400)$ y $x^{2} - 400 = (x - 20)(x + 20)$. Cancelamos $x - 20$ y evaluamos en $x = 20$: $\frac{1200}{40} = 30$.',
      40
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{x^{4} - 1}{x^{2} - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 1 = (x^{2} - 1)(x^{2} + 1)$. Al cancelar $x^{2} - 1$ queda $x^{2} + 1$. Evaluando en $x = 1$: $1 + 1 = 2$.',
      41
    ),
    (
      'Calcula $\lim_{x \to 2} \frac{x^{4} - 16}{x^{2} - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 16 = (x^{2} - 4)(x^{2} + 4)$. Al cancelar $x^{2} - 4$ queda $x^{2} + 4$. Evaluando en $x = 2$: $4 + 4 = 8$.',
      42
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{x^{4} - 81}{x^{2} - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      18::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 81 = (x^{2} - 9)(x^{2} + 9)$. Al cancelar $x^{2} - 9$ queda $x^{2} + 9$. Evaluando en $x = 3$: $9 + 9 = 18$.',
      43
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{4} - 256}{x^{2} - 16}$.',
      'numeric',
      null::jsonb,
      null::integer,
      32::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 256 = (x^{2} - 16)(x^{2} + 16)$. Al cancelar $x^{2} - 16$ queda $x^{2} + 16$. Evaluando en $x = 4$: $16 + 16 = 32$.',
      44
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{x^{4} - 625}{x^{2} - 25}$.',
      'numeric',
      null::jsonb,
      null::integer,
      50::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 625 = (x^{2} - 25)(x^{2} + 25)$. Al cancelar $x^{2} - 25$ queda $x^{2} + 25$. Evaluando en $x = 5$: $25 + 25 = 50$.',
      45
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{x^{4} - 1296}{x^{2} - 36}$.',
      'numeric',
      null::jsonb,
      null::integer,
      72::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 1296 = (x^{2} - 36)(x^{2} + 36)$. Al cancelar $x^{2} - 36$ queda $x^{2} + 36$. Evaluando en $x = 6$: $36 + 36 = 72$.',
      46
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{x^{4} - 2401}{x^{2} - 49}$.',
      'numeric',
      null::jsonb,
      null::integer,
      98::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 2401 = (x^{2} - 49)(x^{2} + 49)$. Al cancelar $x^{2} - 49$ queda $x^{2} + 49$. Evaluando en $x = 7$: $49 + 49 = 98$.',
      47
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{x^{4} - 4096}{x^{2} - 64}$.',
      'numeric',
      null::jsonb,
      null::integer,
      128::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 4096 = (x^{2} - 64)(x^{2} + 64)$. Al cancelar $x^{2} - 64$ queda $x^{2} + 64$. Evaluando en $x = 8$: $64 + 64 = 128$.',
      48
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{4} - 6561}{x^{2} - 81}$.',
      'numeric',
      null::jsonb,
      null::integer,
      162::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 6561 = (x^{2} - 81)(x^{2} + 81)$. Al cancelar $x^{2} - 81$ queda $x^{2} + 81$. Evaluando en $x = 9$: $81 + 81 = 162$.',
      49
    ),
    (
      'Calcula $\lim_{x \to 10} \frac{x^{4} - 10000}{x^{2} - 100}$.',
      'numeric',
      null::jsonb,
      null::integer,
      200::numeric,
      0.000001::numeric,
      'Factorizamos: $x^{4} - 10000 = (x^{2} - 100)(x^{2} + 100)$. Al cancelar $x^{2} - 100$ queda $x^{2} + 100$. Evaluando en $x = 10$: $100 + 100 = 200$.',
      50
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{\sqrt{x} - 1}{x - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.5::numeric,
      0.000001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 1$: $\frac{(\sqrt{x} - 1)(\sqrt{x} + 1)}{(x - 1)(\sqrt{x} + 1)} = \frac{x - 1}{(x - 1)(\sqrt{x} + 1)} = \frac{1}{\sqrt{x} + 1}$. Evaluando en $x = 1$: $\frac{1}{1 + 1} = \frac{1}{2}$.',
      51
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{\sqrt{x} - 2}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.25::numeric,
      0.000001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 2$: $\frac{(\sqrt{x} - 2)(\sqrt{x} + 2)}{(x - 4)(\sqrt{x} + 2)} = \frac{x - 4}{(x - 4)(\sqrt{x} + 2)} = \frac{1}{\sqrt{x} + 2}$. Evaluando en $x = 4$: $\frac{1}{2 + 2} = \frac{1}{4}$.',
      52
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{\sqrt{x} - 3}{x - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 3$: $\frac{(\sqrt{x} - 3)(\sqrt{x} + 3)}{(x - 9)(\sqrt{x} + 3)} = \frac{x - 9}{(x - 9)(\sqrt{x} + 3)} = \frac{1}{\sqrt{x} + 3}$. Evaluando en $x = 9$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      53
    ),
    (
      'Calcula $\lim_{x \to 16} \frac{\sqrt{x} - 4}{x - 16}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.125::numeric,
      0.000001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 4$: $\frac{(\sqrt{x} - 4)(\sqrt{x} + 4)}{(x - 16)(\sqrt{x} + 4)} = \frac{x - 16}{(x - 16)(\sqrt{x} + 4)} = \frac{1}{\sqrt{x} + 4}$. Evaluando en $x = 16$: $\frac{1}{4 + 4} = \frac{1}{8}$.',
      54
    ),
    (
      'Calcula $\lim_{x \to 25} \frac{\sqrt{x} - 5}{x - 25}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.1::numeric,
      0.000001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 5$: $\frac{(\sqrt{x} - 5)(\sqrt{x} + 5)}{(x - 25)(\sqrt{x} + 5)} = \frac{x - 25}{(x - 25)(\sqrt{x} + 5)} = \frac{1}{\sqrt{x} + 5}$. Evaluando en $x = 25$: $\frac{1}{5 + 5} = \frac{1}{10}$.',
      55
    ),
    (
      'Calcula $\lim_{x \to 36} \frac{\sqrt{x} - 6}{x - 36}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.083333::numeric,
      0.001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 6$: $\frac{(\sqrt{x} - 6)(\sqrt{x} + 6)}{(x - 36)(\sqrt{x} + 6)} = \frac{x - 36}{(x - 36)(\sqrt{x} + 6)} = \frac{1}{\sqrt{x} + 6}$. Evaluando en $x = 36$: $\frac{1}{6 + 6} = \frac{1}{12}$.',
      56
    ),
    (
      'Calcula $\lim_{x \to 49} \frac{\sqrt{x} - 7}{x - 49}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.071429::numeric,
      0.001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 7$: $\frac{(\sqrt{x} - 7)(\sqrt{x} + 7)}{(x - 49)(\sqrt{x} + 7)} = \frac{x - 49}{(x - 49)(\sqrt{x} + 7)} = \frac{1}{\sqrt{x} + 7}$. Evaluando en $x = 49$: $\frac{1}{7 + 7} = \frac{1}{14}$.',
      57
    ),
    (
      'Calcula $\lim_{x \to 64} \frac{\sqrt{x} - 8}{x - 64}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.0625::numeric,
      0.000001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 8$: $\frac{(\sqrt{x} - 8)(\sqrt{x} + 8)}{(x - 64)(\sqrt{x} + 8)} = \frac{x - 64}{(x - 64)(\sqrt{x} + 8)} = \frac{1}{\sqrt{x} + 8}$. Evaluando en $x = 64$: $\frac{1}{8 + 8} = \frac{1}{16}$.',
      58
    ),
    (
      'Calcula $\lim_{x \to 81} \frac{\sqrt{x} - 9}{x - 81}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.055556::numeric,
      0.001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 9$: $\frac{(\sqrt{x} - 9)(\sqrt{x} + 9)}{(x - 81)(\sqrt{x} + 9)} = \frac{x - 81}{(x - 81)(\sqrt{x} + 9)} = \frac{1}{\sqrt{x} + 9}$. Evaluando en $x = 81$: $\frac{1}{9 + 9} = \frac{1}{18}$.',
      59
    ),
    (
      'Calcula $\lim_{x \to 100} \frac{\sqrt{x} - 10}{x - 100}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.05::numeric,
      0.000001::numeric,
      'Multiplicamos numerador y denominador por el conjugado $\sqrt{x} + 10$: $\frac{(\sqrt{x} - 10)(\sqrt{x} + 10)}{(x - 100)(\sqrt{x} + 10)} = \frac{x - 100}{(x - 100)(\sqrt{x} + 10)} = \frac{1}{\sqrt{x} + 10}$. Evaluando en $x = 100$: $\frac{1}{10 + 10} = \frac{1}{20}$.',
      60
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{x - 1}{\sqrt{x} - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 1)(\sqrt{x} + 1)}{(\sqrt{x} - 1)(\sqrt{x} + 1)} = \frac{(x - 1)(\sqrt{x} + 1)}{x - 1} = \sqrt{x} + 1$. Evaluando en $x = 1$: $1 + 1 = 2$.',
      61
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x - 4}{\sqrt{x} - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 4)(\sqrt{x} + 2)}{(\sqrt{x} - 2)(\sqrt{x} + 2)} = \frac{(x - 4)(\sqrt{x} + 2)}{x - 4} = \sqrt{x} + 2$. Evaluando en $x = 4$: $2 + 2 = 4$.',
      62
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x - 9}{\sqrt{x} - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      6::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 9)(\sqrt{x} + 3)}{(\sqrt{x} - 3)(\sqrt{x} + 3)} = \frac{(x - 9)(\sqrt{x} + 3)}{x - 9} = \sqrt{x} + 3$. Evaluando en $x = 9$: $3 + 3 = 6$.',
      63
    ),
    (
      'Calcula $\lim_{x \to 16} \frac{x - 16}{\sqrt{x} - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      8::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 16)(\sqrt{x} + 4)}{(\sqrt{x} - 4)(\sqrt{x} + 4)} = \frac{(x - 16)(\sqrt{x} + 4)}{x - 16} = \sqrt{x} + 4$. Evaluando en $x = 16$: $4 + 4 = 8$.',
      64
    ),
    (
      'Calcula $\lim_{x \to 25} \frac{x - 25}{\sqrt{x} - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      10::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 25)(\sqrt{x} + 5)}{(\sqrt{x} - 5)(\sqrt{x} + 5)} = \frac{(x - 25)(\sqrt{x} + 5)}{x - 25} = \sqrt{x} + 5$. Evaluando en $x = 25$: $5 + 5 = 10$.',
      65
    ),
    (
      'Calcula $\lim_{x \to 36} \frac{x - 36}{\sqrt{x} - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      12::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 36)(\sqrt{x} + 6)}{(\sqrt{x} - 6)(\sqrt{x} + 6)} = \frac{(x - 36)(\sqrt{x} + 6)}{x - 36} = \sqrt{x} + 6$. Evaluando en $x = 36$: $6 + 6 = 12$.',
      66
    ),
    (
      'Calcula $\lim_{x \to 49} \frac{x - 49}{\sqrt{x} - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      14::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 49)(\sqrt{x} + 7)}{(\sqrt{x} - 7)(\sqrt{x} + 7)} = \frac{(x - 49)(\sqrt{x} + 7)}{x - 49} = \sqrt{x} + 7$. Evaluando en $x = 49$: $7 + 7 = 14$.',
      67
    ),
    (
      'Calcula $\lim_{x \to 64} \frac{x - 64}{\sqrt{x} - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      16::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 64)(\sqrt{x} + 8)}{(\sqrt{x} - 8)(\sqrt{x} + 8)} = \frac{(x - 64)(\sqrt{x} + 8)}{x - 64} = \sqrt{x} + 8$. Evaluando en $x = 64$: $8 + 8 = 16$.',
      68
    ),
    (
      'Calcula $\lim_{x \to 81} \frac{x - 81}{\sqrt{x} - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      18::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 81)(\sqrt{x} + 9)}{(\sqrt{x} - 9)(\sqrt{x} + 9)} = \frac{(x - 81)(\sqrt{x} + 9)}{x - 81} = \sqrt{x} + 9$. Evaluando en $x = 81$: $9 + 9 = 18$.',
      69
    ),
    (
      'Calcula $\lim_{x \to 100} \frac{x - 100}{\sqrt{x} - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      20::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado del denominador: $\frac{(x - 100)(\sqrt{x} + 10)}{(\sqrt{x} - 10)(\sqrt{x} + 10)} = \frac{(x - 100)(\sqrt{x} + 10)}{x - 100} = \sqrt{x} + 10$. Evaluando en $x = 100$: $10 + 10 = 20$.',
      70
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 1} - 1}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.5::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 1} + 1$: $\frac{(\sqrt{x + 1} - 1)(\sqrt{x + 1} + 1)}{x(\sqrt{x + 1} + 1)} = \frac{x}{x(\sqrt{x + 1} + 1)} = \frac{1}{\sqrt{x + 1} + 1}$. En $x = 0$: $\frac{1}{1 + 1} = \frac{1}{2}$.',
      71
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 4} - 2}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.25::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 4} + 2$: $\frac{(\sqrt{x + 4} - 2)(\sqrt{x + 4} + 2)}{x(\sqrt{x + 4} + 2)} = \frac{x}{x(\sqrt{x + 4} + 2)} = \frac{1}{\sqrt{x + 4} + 2}$. En $x = 0$: $\frac{1}{2 + 2} = \frac{1}{4}$.',
      72
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 9} - 3}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 9} + 3$: $\frac{(\sqrt{x + 9} - 3)(\sqrt{x + 9} + 3)}{x(\sqrt{x + 9} + 3)} = \frac{x}{x(\sqrt{x + 9} + 3)} = \frac{1}{\sqrt{x + 9} + 3}$. En $x = 0$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      73
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 16} - 4}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.125::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 16} + 4$: $\frac{(\sqrt{x + 16} - 4)(\sqrt{x + 16} + 4)}{x(\sqrt{x + 16} + 4)} = \frac{x}{x(\sqrt{x + 16} + 4)} = \frac{1}{\sqrt{x + 16} + 4}$. En $x = 0$: $\frac{1}{4 + 4} = \frac{1}{8}$.',
      74
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 25} - 5}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.1::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 25} + 5$: $\frac{(\sqrt{x + 25} - 5)(\sqrt{x + 25} + 5)}{x(\sqrt{x + 25} + 5)} = \frac{x}{x(\sqrt{x + 25} + 5)} = \frac{1}{\sqrt{x + 25} + 5}$. En $x = 0$: $\frac{1}{5 + 5} = \frac{1}{10}$.',
      75
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 36} - 6}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.083333::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 36} + 6$: $\frac{(\sqrt{x + 36} - 6)(\sqrt{x + 36} + 6)}{x(\sqrt{x + 36} + 6)} = \frac{x}{x(\sqrt{x + 36} + 6)} = \frac{1}{\sqrt{x + 36} + 6}$. En $x = 0$: $\frac{1}{6 + 6} = \frac{1}{12}$.',
      76
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 49} - 7}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.071429::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 49} + 7$: $\frac{(\sqrt{x + 49} - 7)(\sqrt{x + 49} + 7)}{x(\sqrt{x + 49} + 7)} = \frac{x}{x(\sqrt{x + 49} + 7)} = \frac{1}{\sqrt{x + 49} + 7}$. En $x = 0$: $\frac{1}{7 + 7} = \frac{1}{14}$.',
      77
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 64} - 8}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.0625::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 64} + 8$: $\frac{(\sqrt{x + 64} - 8)(\sqrt{x + 64} + 8)}{x(\sqrt{x + 64} + 8)} = \frac{x}{x(\sqrt{x + 64} + 8)} = \frac{1}{\sqrt{x + 64} + 8}$. En $x = 0$: $\frac{1}{8 + 8} = \frac{1}{16}$.',
      78
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 81} - 9}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.055556::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 81} + 9$: $\frac{(\sqrt{x + 81} - 9)(\sqrt{x + 81} + 9)}{x(\sqrt{x + 81} + 9)} = \frac{x}{x(\sqrt{x + 81} + 9)} = \frac{1}{\sqrt{x + 81} + 9}$. En $x = 0$: $\frac{1}{9 + 9} = \frac{1}{18}$.',
      79
    ),
    (
      'Calcula $\lim_{x \to 0} \frac{\sqrt{x + 100} - 10}{x}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.05::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 100} + 10$: $\frac{(\sqrt{x + 100} - 10)(\sqrt{x + 100} + 10)}{x(\sqrt{x + 100} + 10)} = \frac{x}{x(\sqrt{x + 100} + 10)} = \frac{1}{\sqrt{x + 100} + 10}$. En $x = 0$: $\frac{1}{10 + 10} = \frac{1}{20}$.',
      80
    ),
    (
      'Calcula $\lim_{x \to 3} \frac{\sqrt{x + 1} - 2}{x - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.25::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 1} + 2$: $\frac{(\sqrt{x + 1} - 2)(\sqrt{x + 1} + 2)}{(x - 3)(\sqrt{x + 1} + 2)} = \frac{x - 3}{(x - 3)(\sqrt{x + 1} + 2)}$. Al cancelar $x - 3$ y evaluar en $x = 3$: $\frac{1}{2 + 2} = \frac{1}{4}$.',
      81
    ),
    (
      'Calcula $\lim_{x \to 8} \frac{\sqrt{x + 1} - 3}{x - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 1} + 3$: $\frac{(\sqrt{x + 1} - 3)(\sqrt{x + 1} + 3)}{(x - 8)(\sqrt{x + 1} + 3)} = \frac{x - 8}{(x - 8)(\sqrt{x + 1} + 3)}$. Al cancelar $x - 8$ y evaluar en $x = 8$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      82
    ),
    (
      'Calcula $\lim_{x \to 15} \frac{\sqrt{x + 1} - 4}{x - 15}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.125::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 1} + 4$: $\frac{(\sqrt{x + 1} - 4)(\sqrt{x + 1} + 4)}{(x - 15)(\sqrt{x + 1} + 4)} = \frac{x - 15}{(x - 15)(\sqrt{x + 1} + 4)}$. Al cancelar $x - 15$ y evaluar en $x = 15$: $\frac{1}{4 + 4} = \frac{1}{8}$.',
      83
    ),
    (
      'Calcula $\lim_{x \to 5} \frac{\sqrt{x + 4} - 3}{x - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 4} + 3$: $\frac{(\sqrt{x + 4} - 3)(\sqrt{x + 4} + 3)}{(x - 5)(\sqrt{x + 4} + 3)} = \frac{x - 5}{(x - 5)(\sqrt{x + 4} + 3)}$. Al cancelar $x - 5$ y evaluar en $x = 5$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      84
    ),
    (
      'Calcula $\lim_{x \to 12} \frac{\sqrt{x + 4} - 4}{x - 12}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.125::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 4} + 4$: $\frac{(\sqrt{x + 4} - 4)(\sqrt{x + 4} + 4)}{(x - 12)(\sqrt{x + 4} + 4)} = \frac{x - 12}{(x - 12)(\sqrt{x + 4} + 4)}$. Al cancelar $x - 12$ y evaluar en $x = 12$: $\frac{1}{4 + 4} = \frac{1}{8}$.',
      85
    ),
    (
      'Calcula $\lim_{x \to 7} \frac{\sqrt{x + 2} - 3}{x - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 2} + 3$: $\frac{(\sqrt{x + 2} - 3)(\sqrt{x + 2} + 3)}{(x - 7)(\sqrt{x + 2} + 3)} = \frac{x - 7}{(x - 7)(\sqrt{x + 2} + 3)}$. Al cancelar $x - 7$ y evaluar en $x = 7$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      86
    ),
    (
      'Calcula $\lim_{x \to 14} \frac{\sqrt{x + 2} - 4}{x - 14}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.125::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 2} + 4$: $\frac{(\sqrt{x + 2} - 4)(\sqrt{x + 2} + 4)}{(x - 14)(\sqrt{x + 2} + 4)} = \frac{x - 14}{(x - 14)(\sqrt{x + 2} + 4)}$. Al cancelar $x - 14$ y evaluar en $x = 14$: $\frac{1}{4 + 4} = \frac{1}{8}$.',
      87
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{\sqrt{x + 5} - 3}{x - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 5} + 3$: $\frac{(\sqrt{x + 5} - 3)(\sqrt{x + 5} + 3)}{(x - 4)(\sqrt{x + 5} + 3)} = \frac{x - 4}{(x - 4)(\sqrt{x + 5} + 3)}$. Al cancelar $x - 4$ y evaluar en $x = 4$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      88
    ),
    (
      'Calcula $\lim_{x \to 11} \frac{\sqrt{x + 5} - 4}{x - 11}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.125::numeric,
      0.000001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 5} + 4$: $\frac{(\sqrt{x + 5} - 4)(\sqrt{x + 5} + 4)}{(x - 11)(\sqrt{x + 5} + 4)} = \frac{x - 11}{(x - 11)(\sqrt{x + 5} + 4)}$. Al cancelar $x - 11$ y evaluar en $x = 11$: $\frac{1}{4 + 4} = \frac{1}{8}$.',
      89
    ),
    (
      'Calcula $\lim_{x \to 6} \frac{\sqrt{x + 3} - 3}{x - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      0.166667::numeric,
      0.001::numeric,
      'Multiplicamos por el conjugado $\sqrt{x + 3} + 3$: $\frac{(\sqrt{x + 3} - 3)(\sqrt{x + 3} + 3)}{(x - 6)(\sqrt{x + 3} + 3)} = \frac{x - 6}{(x - 6)(\sqrt{x + 3} + 3)}$. Al cancelar $x - 6$ y evaluar en $x = 6$: $\frac{1}{3 + 3} = \frac{1}{6}$.',
      90
    ),
    (
      'Calcula $\lim_{x \to 1} \frac{x^{2} - 1}{\sqrt{x} - 1}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 1 = (x - 1)(x + 1)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 1$: $\frac{(x - 1)(x + 1)(\sqrt{x} + 1)}{x - 1} = (x + 1)(\sqrt{x} + 1)$. En $x = 1$: $(2)(2) = 4$.',
      91
    ),
    (
      'Calcula $\lim_{x \to 4} \frac{x^{2} - 16}{\sqrt{x} - 2}$.',
      'numeric',
      null::jsonb,
      null::integer,
      32::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 16 = (x - 4)(x + 4)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 2$: $\frac{(x - 4)(x + 4)(\sqrt{x} + 2)}{x - 4} = (x + 4)(\sqrt{x} + 2)$. En $x = 4$: $(8)(4) = 32$.',
      92
    ),
    (
      'Calcula $\lim_{x \to 9} \frac{x^{2} - 81}{\sqrt{x} - 3}$.',
      'numeric',
      null::jsonb,
      null::integer,
      108::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 81 = (x - 9)(x + 9)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 3$: $\frac{(x - 9)(x + 9)(\sqrt{x} + 3)}{x - 9} = (x + 9)(\sqrt{x} + 3)$. En $x = 9$: $(18)(6) = 108$.',
      93
    ),
    (
      'Calcula $\lim_{x \to 16} \frac{x^{2} - 256}{\sqrt{x} - 4}$.',
      'numeric',
      null::jsonb,
      null::integer,
      256::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 256 = (x - 16)(x + 16)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 4$: $\frac{(x - 16)(x + 16)(\sqrt{x} + 4)}{x - 16} = (x + 16)(\sqrt{x} + 4)$. En $x = 16$: $(32)(8) = 256$.',
      94
    ),
    (
      'Calcula $\lim_{x \to 25} \frac{x^{2} - 625}{\sqrt{x} - 5}$.',
      'numeric',
      null::jsonb,
      null::integer,
      500::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 625 = (x - 25)(x + 25)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 5$: $\frac{(x - 25)(x + 25)(\sqrt{x} + 5)}{x - 25} = (x + 25)(\sqrt{x} + 5)$. En $x = 25$: $(50)(10) = 500$.',
      95
    ),
    (
      'Calcula $\lim_{x \to 36} \frac{x^{2} - 1296}{\sqrt{x} - 6}$.',
      'numeric',
      null::jsonb,
      null::integer,
      864::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 1296 = (x - 36)(x + 36)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 6$: $\frac{(x - 36)(x + 36)(\sqrt{x} + 6)}{x - 36} = (x + 36)(\sqrt{x} + 6)$. En $x = 36$: $(72)(12) = 864$.',
      96
    ),
    (
      'Calcula $\lim_{x \to 49} \frac{x^{2} - 2401}{\sqrt{x} - 7}$.',
      'numeric',
      null::jsonb,
      null::integer,
      1372::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 2401 = (x - 49)(x + 49)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 7$: $\frac{(x - 49)(x + 49)(\sqrt{x} + 7)}{x - 49} = (x + 49)(\sqrt{x} + 7)$. En $x = 49$: $(98)(14) = 1372$.',
      97
    ),
    (
      'Calcula $\lim_{x \to 64} \frac{x^{2} - 4096}{\sqrt{x} - 8}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2048::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 4096 = (x - 64)(x + 64)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 8$: $\frac{(x - 64)(x + 64)(\sqrt{x} + 8)}{x - 64} = (x + 64)(\sqrt{x} + 8)$. En $x = 64$: $(128)(16) = 2048$.',
      98
    ),
    (
      'Calcula $\lim_{x \to 81} \frac{x^{2} - 6561}{\sqrt{x} - 9}$.',
      'numeric',
      null::jsonb,
      null::integer,
      2916::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 6561 = (x - 81)(x + 81)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 9$: $\frac{(x - 81)(x + 81)(\sqrt{x} + 9)}{x - 81} = (x + 81)(\sqrt{x} + 9)$. En $x = 81$: $(162)(18) = 2916$.',
      99
    ),
    (
      'Calcula $\lim_{x \to 100} \frac{x^{2} - 10000}{\sqrt{x} - 10}$.',
      'numeric',
      null::jsonb,
      null::integer,
      4000::numeric,
      0.000001::numeric,
      'Factorizamos $x^{2} - 10000 = (x - 100)(x + 100)$ y racionalizamos el denominador multiplicando por $\sqrt{x} + 10$: $\frac{(x - 100)(x + 100)(\sqrt{x} + 10)}{x - 100} = (x + 100)(\sqrt{x} + 10)$. En $x = 100$: $(200)(20) = 4000$.',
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
  select id from public.modules where slug = 'limites-factorizacion-racionalizacion-100'
) as m
where not exists (
  select 1
  from public.exercises e
  where e.module_id = m.id
);

# Changelog

## v0.3 — мастер-компоновка и кузовная концепция (2026-12-19)

- Added one shared parameter library for the 1:10 layout, coordinate datums,
  wheel centres, frame envelopes, powertrain/electronics envelopes, candidate
  body mounts, suspension points, and component IDs.
- Added a unified OpenSCAD layout assembly. It shows only bounding envelopes
  and interface markers; no detailed frame, axle, suspension, or body surfaces.
- Added `MASTER_LAYOUT.md`, `MASTER_DIMENSIONS.md`, and `INTERFACES.md`.
- Updated `PARTS_REGISTER.csv` to include master-layout components and IDs.
- По согласованию предложено и реализовано разделение заводского кузова на панели по дверным/крыше швам; двери неподвижные.
- Добавлены параметры кузовных оценок, профильные панели, капот, крыша, задняя дверь, бамперы, облицовка, арки, остекление и наружные детали.
- Добавлены скрытые кандидатные опоры кузова/аксессуаров и отдельные LHD-компоненты салона; отверстия крепления и поверхности остаются предварительными.
- Созданы отдельные SCAD-обёртки частей BODY-017…036 и сборка `JIMNY_JB74_RC10_body_v03.scad`.
- Added `BODY_DESIGN.md` and `VALIDATION_REPORT.md`. The original v0.1 and the
  shared master dimension values remain unchanged.
- Установлен официальный OpenSCAD 2026.12.19 universal snapshot; приложение прошло проверку Gatekeeper как notarized Developer ID.
- Сборка полностью отрендерена в CGAL и Manifold; 20 обёрток экспортированы и проверены ADMesh на открытые рёбра и вырожденные грани. Физическая печать, междетальные зазоры и производственная пригодность не подтверждены.
- После визуального рендера нижние края расширителей арок ограничены линией порога, а оценочные точки крепления зеркал перемещены к стойке A; мастер-размеры сохранены.
- Капот и передняя фасция сопряжены через переходные панели крыльев; ветровое стекло доведено до крыши/капота и объединено со стойками A. Оконные вставки привязаны к реальным вырезам с оценочным зазором 0.25 мм.
- По обратной связи усилены сопряжения передка: добавлено 0.5 мм CAD-перекрытие капота с крыльями и решётки с фасцией; передняя кромка капота доведена до передней плоскости. Крыша получила внутреннюю перемычку, верх ветрового стекла привязан к её нижней плоскости, добавлен верхний уплотнитель.
- Повторно проверены CGAL/Manifold-рендеры и затронутые STL: открытых рёбер и вырожденных граней нет. Изменения не затрагивают мастер-размеры; посадки и прозрачное остекление физически не примерялись.
- По обратной связи верх боковых дверей поднят до Z=171.4 мм с перекрытием под крышей 0.5 мм; верх задней двери заведён под крышу на 2 мм, окно скорректировано до оценочных 82 × 28 мм. Фасция с фарами опущена к бамперу (центр Z=95 мм); мастер-размеры и колёсные центры не менялись.
- После этих правок сборка повторно отрендерена в CGAL и Manifold; оба STL имеют 17 замкнутых компонентов без открытых рёбер, вырожденных граней, перевёрнутых фасет и обратных рёбер. Все 20 обёрток частей проверены CGAL/ADMesh; физическая посадка и печать не выполнялись.
- Preserved the existing `JIMNY_JB74_RC10_master_v01.scad` source unchanged.
- Marked component packaging, frame position, and suspension points as
  assumptions requiring confirmation against selected hardware and prototypes.

## v0.2 — preliminary body concept

- See the existing `JIMNY_JB74_RC10_master_v01.scad`; this filename retains
  the original master-file naming, while its source header identifies concept
  revision v0.2.

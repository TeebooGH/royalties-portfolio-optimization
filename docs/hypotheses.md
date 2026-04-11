# Squelette du projet (à refiner)

```
royalties-portfolio-optimization/
│
├── pyproject.toml          ← géré par uv
├── README.md               ← en anglais, avec badges
├── .gitignore
│
├── src/
│   ├── __init__.py
│   ├── models/
│   │   ├── __init__.py
│   │   ├── yield_curve.py      ← Nelson-Siegel
│   │   ├── royalties.py        ← modélisation des flux
│   │   └── portfolio.py        ← optimisation ALM
│   └── utils/
│       ├── __init__.py
│       ├── finance.py          ← duration, prix, surplus
│       └── plotting.py         ← toutes les fonctions graphiques
│
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_royalty_modeling.ipynb
│   ├── 03_alm_optimization.ipynb
│   └── 04_stress_testing.ipynb
│
├── figures/                ← PNG exportés depuis notebooks
│   └── *.png
│
└── docs/
    ├── report/
    │   ├── main.typ
    │   └── report.pdf
    └── planning/
        └── project_charter.pdf
```
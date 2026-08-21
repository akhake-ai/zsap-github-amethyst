# ZSAP GitHub Amethyst

## 📦 Package: `ZSAP_GITHUB_AMETHYST`

> SAP Custom Development Package | DD ID: `ZDDE-000001` | FS ID: `ZFSE-000001`

---

## 📁 Repository Structure

```
zsap-github-amethyst/
├── src/
│   ├── cds/
│   │   └── Z_I_LANGUAGE.ddls.asddls     # CDS Interface View for Languages
│   └── package/
│       └── ZSAP_GITHUB_AMETHYST.devc.xml # Package Definition
└── README.md
```

---

## 📄 Objects

### 1. `Z_I_LANGUAGE` — CDS Interface View

| Property        | Value                                      |
|-----------------|--------------------------------------------|
| **Type**        | CDS Interface View `Z_I_*`               |
| **DD ID**       | `ZDDE-000001`                              |
| **FS ID**       | `ZFSE-000001`                              |
| **Source CDS**  | `I_Language`, `I_LanguageText`             |
| **Filter**      | Languages `EN` and `DE` only              |
| **Auth Check**  | `#CHECK` enabled                           |
| **Clean Core**  | ✅ Uses standard VDM CDS no direct tables |

---

## 🔧 Package Details

| Property              | Value                    |
|-----------------------|--------------------------|
| **Package Name**      | `ZSAP_GITHUB_AMETHYST`   |
| **Application Component** | `CA`                 |
| **Transport Layer**   | `ZDEV`                   |
| **Developer**         | `amol.khake`             |
| **Created On**        | `2026-08-21`             |

---

## 📝 Modification Log

| Date       | Developer   | Transport  | Description         |
|------------|-------------|------------|---------------------|
| 2026-08-21 | amol.khake  | ZGHK000001 | Initial Creation    |

---

## ⚠️ Code Review Notes

- Hardcoded language values `'EN'` and `'DE'` are **intentional per requirement**.
- `IN` operator avoided — CDS uses `OR` condition instead.
- Clean Core compliant: `I_Language` & `I_LanguageText` used instead of `T002`/`T002T`.

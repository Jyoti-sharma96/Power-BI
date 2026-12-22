# Student Performance Analysis Dashboard

An interactive **Microsoft Power BI** dashboard for exploring student academic performance, attendance, and behaviour. The report brings student-level and subject-level information together so that users can review overall results, compare performance across subjects and classes, and inspect an individual student's progress.

## Project File

- **Power BI report:** `final exam project.pbix`
- **README:** `README.md`

## Dashboard Pages

The report contains four pages:

### 1. Page 1 — Performance Overview
A high-level summary of student performance, including:
- Total number of students
- Average score percentage
- Attendance percentage
- Average score by subject, with class-based comparison

Use this page to get a quick view of overall academic performance.

### 2. Page 2 — Student and Subject Details
A detailed table containing student and assessment information, including:
- Student ID and name
- Class and section
- Subject and term
- Score percentage
- Performance category

The page includes slicers for class, section, subject, and term to help narrow the results.

### 3. Student Profile
A focused view for examining student performance over time. It includes:
- Score percentage trend by term
- Attendance percentage
- Behaviour count by type
- Score percentage
- Subject- and term-level performance details

Class, section, and subject slicers help users focus the profile view on the relevant group or subject.

### 4. Tooltip — Student and Subject
A supporting detail page designed to provide additional context when exploring student and subject information. It includes:
- Student, term, subject, and score details
- Behaviour distribution by behaviour type
- Filters for class, section, term, subject, and student ID

## Data Model

The report references the following model entities:

| Entity | Purpose indicated by report fields |
|---|---|
| `Students` | Student ID, name, class, and section |
| `Scores` | Subject, term, student ID, and score |
| `Behaviour` | Behaviour type |
| `Measures (2)` | Calculated values used in report visuals |

### Key measures used
- `Total Students`
- `Avg % Score`
- `Average Score per Subject`
- `Attendance %`
- `% Scores`
- `Performance Category`
- `Behaviour Count per Type`


## Tools and Technologies

- **Microsoft Power BI Desktop** — report authoring and interactive visualisation
- **Power Query** — data preparation, if used in the original report workflow
- **DAX** — measures and calculated metrics referenced by the report

## How to Open the Project

1. Install or open **Microsoft Power BI Desktop**.
2. Open `final exam project.pbix`.
3. Wait for the report and data model to load.
4. Navigate through the report pages using the page tabs.
5. Use the slicers to filter the visuals by class, section, subject, term, or student where available.
6. Select relevant chart elements to explore cross-filtering between visuals.

If Power BI prompts for data-source credentials or reports that a source cannot be be reached, configure the original data connection in **Transform data → Data source settings**. The PBIX report definition inspected for this README does not identify the original source location.

## Suggested Use Cases

- Review overall student performance and attendance.
- Compare average scores across subjects and classes.
- Identify students or subjects that may need additional attention.
- Track score percentage across academic terms.
- Review behaviour patterns alongside academic indicators.

## Notes

- The report's first two pages are named `Page 1` and `Page 2` in the Power BI file.
- The student profile and tooltip pages are named `Student Profile` and `Tooltip-Student and Subject`.
- Metric definitions, grading thresholds, and the underlying data source should be confirmed in the Power BI model before using the dashboard for formal academic decisions.

---

**Jyoti Sharma**


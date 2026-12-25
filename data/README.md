# Data

The analysis uses `Cleaned_Mapping_Data.xlsx`: a survey of 1,010 SMEs in Nairobi, Kenya. It holds firm-level GPS coordinates together with owner characteristics.

The file is **not included** in this repository. It was provided for coursework, and exact business locations combined with owner details could identify the respondents.

To run the analysis, place the file in this folder as `data/Cleaned_Mapping_Data.xlsx`. The scripts use these columns:

| Column | Description |
|---|---|
| `Cop_With_Tech` | Outcome: technology-coping score (1–5) |
| `Access_to_Technology`, `ICT_Competency`, `Openness`, `W_Interdisciplinary`, `W_Training`, `M_Digital_Skills` | Composite scores (1–5) |
| `Collaboration`, `Finance_barrier`, `Gov_barrier` | Indicators (0/1) |
| `Total_Number_Employed` | Number of employees (log-transformed as `log1p`) |
| `_geopoint_latitude`, `_geopoint_longitude` | GPS location of the SME |

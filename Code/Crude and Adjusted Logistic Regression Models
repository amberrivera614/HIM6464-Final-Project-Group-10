libname ac "\\net.ucf.edu\Users\KnightsDrive\ad570802\HIM6464C";
data one; 
set ac.bc;
run;
data one;
set one;
if Rural_Urban = "Rural" then Rural_Urban2 = 1;
    else if Rural_Urban = "Urban" then Rural_Urban2 = 0;
run;
proc freq data = one;
    tables Rural_Urban2;
    title "Frequency of Rural and Urban Patients";
run;
proc format;
    value rural
        0 = "Urban"
        1 = "Rural";
run;
data one;
    set one;

    if Up_To_Date_Screening = "Yes" then Up_To_Date_Screening2 = 1;
    else if Up_To_Date_Screening = "No" then Up_To_Date_Screening2 = 0;
run;

proc freq data = one;
    tables Up_To_Date_Screening2;
    title "Frequency of Breast Cancer Screening";
run;
proc format;
    value screening
        0 = "No"
        1 = "Yes";
run;
data one;
    set one;

    if Race_Ethnicity = "White" then Race_Ethnicity2 = 1;
    else if Race_Ethnicity = "Black" then Race_Ethnicity2 = 2;
    else if Race_Ethnicity = "Asian" then Race_Ethnicity2 = 3;
    else if Race_Ethnicity = "Hispanic" then Race_Ethnicity2 = 4;
run;

proc freq data = one;
    tables Race_Ethnicity2;
    title "Frequency of Race and Ethnicity";
run;
proc format;
    value race
        1 = "White"
        2 = "Black"
        3 = "Asian"
        4 = "Hispanic";
run;
data one;
    set one;

    if Insurance = "Commercial" then Insurance2 = 1;
    else if Insurance = "Medicare" then Insurance2 = 2;
    else if Insurance = "Medicaid" then Insurance2 = 3;
run;

proc freq data = one;
    tables Insurance2;
    title "Frequency of Insurance Type";
run;
proc format;
    value insurance
        1 = "Commercial"
        2 = "Medicare"
        3 = "Medicaid";
run;
data one;
    set one;

    if Annual_Wellness_Visit = "Yes" then Annual_Wellness_Visit2 = 1;
    else if Annual_Wellness_Visit = "No" then Annual_Wellness_Visit2 = 0;
    else Annual_Wellness_Visit2 = .;
run;

proc freq data = one;
    tables Annual_Wellness_Visit2;
    title "Frequency of Annual Wellness Visits";
run;
proc format;
    value yesno
        0 = "No"
        1 = "Yes";
run;
data one;
    set one;

    if PCP_Assigned = "Yes" then PCP_Assigned2 = 1;
    else if PCP_Assigned = "No" then PCP_Assigned2 = 0;
    else PCP_Assigned2 = .;
run;
proc freq data = one;
    tables PCP_Assigned2;
    title "Frequency of Assigned Primary Care Provider";
run;
proc format;
    value yesno
        0 = "No"
        1 = "Yes";
run;
proc logistic data = one descending;
    class Rural_Urban2 (ref="0") / param=ref;
    model Up_To_Date_Screening2 = Rural_Urban2;
    title "Crude Logistic Regression: Rural vs. Urban Breast Cancer Screening";
run;
proc logistic data = one descending;
    class Rural_Urban2 (ref="0")
          No_Show_History
          Race_Ethnicity2 (ref="1")
          Insurance2 (ref="1")
          Annual_Wellness_Visit2 (ref="0")
          PCP_Assigned2 (ref="0") / param=ref;

    model Up_To_Date_Screening2 =
          Rural_Urban2
          No_Show_History
          Race_Ethnicity2
          Insurance2
          Annual_Wellness_Visit2
          PCP_Assigned2;

    title "Adjusted Logistic Regression: Breast Cancer Screening";
run;

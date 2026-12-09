/*************************************************************************/
/* HIM 6464C Final Project                                               */
/* Evidence-Based Quality Improvement Analytics Project              	*/
/*************************************************************************/
 
/* Name(s): Amber Rivera, Adriann Caprice, Catiana Benoit */
/* Group #: Group 10 */
/* GitHub URL: https://github.com/amberrivera614/HIM6464-Final-Project-Group-10.git */
/* Research Question:Among patients eligible for breast cancer screening within the healthcare system (women aged 40-74 years of age), do breast cancer screening rates differ between rural and urban patients, and is receiving a screening reminder associated with being up-to-date on breast cancer screening? */
 
/*************************************************************************/
/* LIBNAME STATEMENT                                                     */
/*************************************************************************/
 
libname final "C:\Users\am736446\Downloads";
 
/*************************************************************************/
/* ODS HTML SETUP                                                       */
/*************************************************************************/
 
ods _all_ close;
 
ods html path="C:\Users\am736446\Downloads"
                        	gpath="C:\Users\am736446\Downloads"
file="Final_Project.html"
style=htmlblue;
 
ods graphics on;
ods escapechar="^";
options accessibletable;
title;
footnote;
 
/*************************************************************************/
/* PART 1: RESEARCH QUESTION                                     	*/
/*************************************************************************/
 
ods escapechar='^';
ods text = "^{style [fontweight=bold fontsize=14pt] Research Question}";
 
ods text = "Among patients eligible for breast cancer screening within the healthcare system (women aged 40-74 years of age), do breast cancer screening rates differ between rural and urban patients, and is receiving a screening reminder associated with being up-to-date on breast cancer screening?";
 
ods text = "^{style [fontweight=bold fontsize=14pt] Hypothesis}";
 
ods text = "Among patients eligibile for breast cancer screening, breast cancer screening rates will differ between rural and urban patients. Patients who recieve a reminder will be more likely to be up-to-date on breast cancer screening than patients who do not receive a reminder.";
 
 
/*************************************************************************/
/* PART 2: ANALYSIS                                                      */
/*************************************************************************/
 
ods text = "
^{style [fontweight=bold fontsize=14pt] Methods}";
 
ods text = "
 
Data Preparation and Formats ";
 
 
 
 
 
/*************************************************************************/
/* TABLE 1: DESCRIPTIVE ANALYSIS                                    	*/
/*************************************************************************/
ods graphics on;
 
/* Create age groups */
data study_pop;
          	set final.bc;
 
          	length age_group $5;
 
          	if 40 <= Age <= 49 then age_group = "40-49";
          	else if 50 <= Age <= 59 then age_group = "50-59";
          	else if 60 <= Age <= 69 then age_group = "60-69";
          	else if 70 <= Age <= 74 then age_group = "70-74";
run;
 
ods text ="^{style [fontweight=bold fontsize=12pt] Table 1. Study Population Characteristics}";
title "Table 1. Study Population Characteristics";
 
proc tabulate data=study_pop;
          	class age_group Race_Ethnicity Rural_Urban;
 
          	table
                        	(age_group Race_Ethnicity Rural_Urban),
                        	N="Count";
run;
title;
 
title1 "Table 2. Factors Associated with Up-To-Date Breast Cancer Screening";
 
proc freq data=study_pop;
          	tables
                        	Rural_Urban*Up_To_Date_Screening
          	 Missed_Screening_Opportunity*Up_To_Date_Screening
                        	/ chisq;
run;
title1;
 
 
/*************************************************************************/
/* GRAPH 1                                                              */
/*************************************************************************/
 
title1 "Figure 1. Breast Cancer Screening Status by Rural or Urban Residence";
 
ods graphics on;
 
title1 "Figure 1. Breast Cancer Screening by Rural or Urban Residence";
 
proc sgplot data=final.bc;
          	vbar Rural_Urban /
                        	group=Up_To_Date_Screening
                        	groupdisplay=cluster
                        	datalabel;
          	xaxis label="Residence";
          	yaxis label="Number of Patients" grid;
run;
title1;
 
 
/*************************************************************************/
/* GRAPH 2                                                              */
/*************************************************************************/
 
title1 "Figure 2. Breast Cancer Screening Status by Reminder Status";
 
proc sgplot data=final.bc;
          	vbar Reminder_Sent /
                        	group=Up_To_Date_Screening
                        	groupdisplay=cluster
                        	datalabel;
          	xaxis label="Screening Reminder Sent";
          	yaxis label="Number of Patients" grid;
run;
title1;
          	
 
/*************************************************************************/
/* CRUDE LOGISTIC REGRESSION                                        	*/
/*************************************************************************/
data one;
title1 "Crude Logistic Regression";
 
data rural_model;
          	set final.bc;
          	if Rural_Urban = "Rural" then Rural_Urban2 = 1;
          	else if Rural_Urban = "Urban" then Rural_Urban2 = 0;
 
          	if Up_To_Date_Screening = "Yes" then Up_To_Date_Screening2 = 1;
          	else if Up_To_Date_Screening = "No" then Up_To_Date_Screening2 = 0;
run;
 
proc freq data=rural_model;
          	tables Rural_Urban2;
          	title "Frequency of Rural and Urban Patients";
run;
 
proc format;
          	value rural
          	0 = "Urban"
          	1 = "Rural";
run;
 
proc freq data=rural_model;
          	tables Up_To_Date_Screening2;
          	title "Frequency of Breast Cancer Screening";
run;
 
proc format;
          	value screening
          	0 = "No"
          	1 = "Yes"
run;
 
data one;
          	set final.bc;
          	if Race_Ethnicity = "White" then Race_Ethnicity2 = 1;
          	else if Race_Ethnicity = "Black" then Race_Ethnicity2 = 2;
          	else if Race_Ethnicity = "Asian" then Race_Ethnicity2 = 3;
          	else if Race_Ethnicity = "Hispanic" then Race_Ethnicity2 = 4;
run;
 
proc freq data=one;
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
 
/* Insurance */
 
data one;
          	set final.bc;
          	if Insurance = "Commercial" then Insurance2 = 1;
          	else if Insurance = "Medicare" then Insurance2 = 2;
          	else if Insurance = "Medicaid" then Insurance2 = 3;
run;
 
proc freq data=one;
          	tables Insurance2;
          	title "Frequency of Insurance Type";
run;
 
proc format;
          	value insurance
          	1 = "Commercial"
          	2 = "Medicare"
          	3 = "Medicaid"
run;
 
data one;
          	set final.bc;
          	if Annual_Wellness_Visit = "Yes" then Annual_Wellness_Visit2 = 1;
          	else if Annual_Wellness_Visit = "No" then Annual_Wellness_Visit2 = 0;
          	else if Annual_Wellness_Visit2 = .;
run;
 
proc freq data=one;
          	tables Annual_Wellness_Visit2;
          	title "Frequency of Annual Wellness Visits";
run;
 
proc format;
          	value yesno
          	0 = "No"
          	1 = "Yes"
run;
 
/* PCP */
data one;
          	set final.bc;
          	if PCP_Assigned = "Yes" then PCP_Assigned2 = 1;
          	else if PCP_Assigned = "No" then PCP_Assigned2 = 0;
          	else PCP_Assigned2 = .;
run;
 
proc freq data=one;
          	tables PCP_Assigned2;
          	title "Frequency of Assigned Primary Care Provider";
run;
 
title1 "Crude Logistic Regression";
 
proc logistic data=rural_model descending;
          	class Rural_Urban2 (ref="0") / param=ref;
          	model Up_To_Date_Screening2 = Rural_Urban2;
          	title "Crude Logistic Regression: Rural vs Urban Brease Cancer Screening";
run;
 
 
/*************************************************************************/
/* ADJUSTED LOGISTIC REGRESSION                                     	*/
/*************************************************************************/
 
title1 "Adjusted Logistic Regression";
 
title1 "Adjusted Logistic Regression";
proc logistic data =final.bc descending;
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


data analysis;
	set final.bc;

	if Rural_Urban = "Rural" then Rural_Urban2 = 1;
	else if Rural_Urban = "Urban" then Rural_Urban2 = 0;

	if Up_To_Date_Screening = "Yes" then Up_To_Date_Screening2 = 1;
	if Up_To_Date_Screening = "No" then Up_To_Date_Screening2 = 0;

	if Race_Ethnicity = "White" then Race_Ethnicity2 = 1;
	else if Race_Ethnicity = "Black" then Race_Ethnicity2 = 2;
	else if Race_Ethnicity = "Asian" then Race_Ethnicity2 = 3;
	else if Race_Ethnicity = "Hispanic" then Race_Ethnicity2 = 4;

	if Insurance = "Commercial" then Insurance2 = 1;
	else if Insurance = "Medicare" then Insurance2 = 2;
	else if Insurance = "Medicaid" then Insurance2 = 3;

	if Annual_Wellness_Visit = "Yes" then Annual_Wellness_Visit2 = 1;
	if Annual_Wellness_Visit = "No" then Annual_Wellness_Visit2 = 0;

	if PCP_Assigned = "Yes" then PCP_Assigned2 = 1;
	else if PCP_Assigned = "No" then PCP_Assigned2= 0;
run;

proc logistic data = analysis descending;
	class Rural_Urban2 (ref="0")
		No_Show_History
		Race_Ethnicity2 (ref="1")
		Insurance2 (ref="1")
		Annual_Wellness_Visit2 (ref="0")
		PCP_Assigned2 (ref="0")
		/ param=ref;

	model Up_To_Date_Screening2 = 
		Rural_Urban2
		No_Show_History
		Race_Ethnicity2
		Insurance2
		Annual_Wellness_Visit2
		PCP_Assigned2;
run;
	
 
 
/*************************************************************************/
/* PART 3: EHR DATA VALIDITY                                     	*/
/*************************************************************************/
 
ods text = "
^{style [fontweight=bold fontsize=14pt] EHR Data Validity Assessment}
          	
Data quality is important because the accuracy and completeness of EHR data can affect how reliably the dataset reflects the quality of care patients receive. When reviewing this dataset, some variables are likely to be captured accurately, while certain information may be incomplete or missing altogether.  Variables like patient ID, age, insurance, PCP, and clinic are likely to be captured more consistently because they are commonly collected as part of the registration process.  However, breast cancer screening information may be captured less consistently. Follow-up care and missed screening opportunities can also be inaccurate when patients are seen outside of the organization. These gaps can create measurement bias by underestimating screening rates or making disparities appear more significant than they really are.  The dataset only reflects documented care and does not tell the full story of patient’s care. One of the biggest concerns is imaging performed outside of the organization. A patient who receives a mammogram outside of the organization may appear overdue if that screening is not documented in the EHR.  Missing prior mammograms could make screening rates appear lower than they actually are. This makes it difficult to measure screening rates accurately. Missing prior images can also limit comparison with previous mammograms and may contribute to additional imaging, repeat testing, delayed follow-up, increased costs, and patient safety concerns. Having complete and accessible imaging records can help reduce duplicate testing, improve efficiency, and prevent unnecessary costs.
 
Important breast cancer screening-related information is also missing from the dataset, including mammogram results and how those results are communicated to patients. The dataset is also missing the patient's family history, risk status, symptoms, and reasons for declining screening.  Without this context, it can be difficult to determine whether a screening gap represents patient preference, clinical decision-making, outside care, incomplete documentation, or a true missed opportunity. The case study demonstrates the ways inaccurate EHR data can impact reporting and patient care.  The case describes a patient who received a delay in diagnosis and care due to an abnormal mammogram remaining in a draft report.  The automated EHR process communicated to the patient and provider that the mammogram was normal.  This example shows that although EHR data may appear complete, it can still be missing important clinical information. Overall, the findings provide useful insight into potential disparities in documented breast cancer screenings but the EHR may not capture the full picture of up-to-date breast cancer screening rates within the healthcare system.
 
";
 
/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION                              	*/
/*************************************************************************/
 
ods text = "
^{style [fontweight=bold fontsize=14pt] Executive Recommendation}
Executive Recommendation: Improving Breast Cancer Screening Performance and Data Quality
Prepared for: Chief Quality Officer and Quality Improvement Committee
Breast cancer screening remains below organizational targets and varies across patient populations, particularly between rural and urban communities. Our analysis identified an important geographic disparity in breast cancer screening, with urban patients demonstrating higher screening rates than rural patients. Patients who received reminders also had higher screening rates, while missed appointments and screening opportunities were also evident among patients who were not up to date. These findings align with Sprague et al. (2021), which identifies important challenges to effective breast cancer control in rural settings, including geographic distance and reduced access to healthcare services. Sprague et al. (2021) further emphasizes that failures in EHR reporting and follow-up can affect patient safety and the reliability of quality measurement. Our findings must also be interpreted within the limitations of the EHR-derived data. Mammograms completed outside the health system may not be captured in the EHR, potentially underestimating screening rates and affecting the accuracy of quality measures.
Based on our analysis and the evidence presented by Sprague et al. (2021), we recommend investing in three coordinated interventions: The first recommended intervention is the expansion of reminder systems and targeted outreach programs, particularly for rural patients and those with missed screening opportunities. The second recommended intervention is patient navigation to assist with appointment coordination and barriers to screening access. The third recommended intervention is improved health information exchange and screening-tracking processes to strengthen the completeness and reliability of EHR data. Informatics improvements should prioritize incorporating external mammography records and monitoring screening performance across patient populations. Over the next year, leadership should monitor for an increase in overall screening completion rates, a decrease in rural-urban screening gap, and an increase in screening completion following reminder notifications. Organizational investment is warranted because this combined strategy directly addresses the disparities identified in our analysis while strengthening the data infrastructure needed to measure improvement and guide future quality initiatives.
";
 
/*************************************************************************/
/* PART 5: AI EVALUATION                             	                                 	*/
/*************************************************************************/
 
ods text = "
^{style [fontweight=bold fontsize=14pt] AI Evaluation}
Microsoft Copilot
Microsoft Copilot was selected among all members to assist with generating the AI Executive Recommendation because it provided an efficient way to synthesize our team’s analysis, the required reading, EHR-data quality concerns, and project requirements into a concise recommendation appropriate for organizational leadership. Copilot performed well summarizing the key findings from the breast cancer screening analysis, limitations of EHR-derived data, trends relating to rural populations, no-show appointments, and appointment reminders. It also highlighted the importance of rural disparities, which was consistent with the required Sprague et al. literature. However, Copilot was used to support organization and communication rather than completely replace our group’s analysis or interpretation of the data. The AI-generated response required verification and revision. It originally referenced a Harvard EHR case study although I provided the Sprague et al. peer reviewed journal in the original prompt. This was due to the project’s instructions referencing a Harvard EHR study. Copilot does not have the actual dataset so it was not able to determine the magnitude or statistical significance of our findings. Overall, Copilot produced a clear, leadership-appropriate framework, but human review was still necessary to ensure the final recommendation accurately reflects our analysis and supporting evidence.
 
";
/*************************************************************************/
/* CLOSE ODS                                                            */
/*************************************************************************/
ods _all_ close;

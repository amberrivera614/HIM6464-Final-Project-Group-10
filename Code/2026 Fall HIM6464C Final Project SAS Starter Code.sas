/*************************************************************************/
/* HIM 6464C Final Project                                               */
/* Evidence-Based Quality Improvement Analytics Project                  */
/*************************************************************************/

/* Name(s): Amber Rivera, Adriann Caprice, Catiana Benoit */
/* Group #: Group 10 */
/* GitHub URL: https://github.com/HIM6464-Final-Project-Group-10.git */
/* Research Question: */

/*************************************************************************/
/* LIBNAME STATEMENT                                                     */
/*************************************************************************/

libname final "C:\Users\am736446\Downloads";

/*************************************************************************/
/* ODS HTML SETUP                                                       */
/*************************************************************************/

ods html path="..."
file="Final_Project.html"
style=htmlblue;

title;
footnote;

/*************************************************************************/
/* PART 1: RESEARCH QUESTION                                         */
/*************************************************************************/

ods text = "
^{style [fontweight=bold fontsize=14pt] Research Question}

Among patients eligible for breast cancer screening within the healthcare system (women aged 40-74 years of age), do breast cancer screening rates differ between rural and urban patients, and is receiving a screening reminder associated with being up-to-date on breast cancer screening?
Hypothesis:
Among patients eligible for breast cancer screening, breast cancer screening rates will differ between rural and urban patients. Patients who receive a reminder will be more likely to be up-to-date on breast cancer screening than patients who do not receive a reminder. 
";

/*************************************************************************/
/* PART 2: ANALYSIS	                                                     */
/*************************************************************************/

ods text = "
^{style [fontweight=bold fontsize=14pt] Methods}

Data Preparation and Formats";




/*************************************************************************/
/* TABLE 1: DESCRIPTIVE ANALYSIS                                        */
/*************************************************************************/

title1 "Table 1. Study Population Characteristics";

proc freq data=final.bc_data;
tables ...
;
run;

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
/* CRUDE LOGISTIC REGRESSION                                            */
/*************************************************************************/

title1 "Crude Logistic Regression";

proc logistic data=final.bc_data descending;
...
run;

/*************************************************************************/
/* ADJUSTED LOGISTIC REGRESSION                                         */
/*************************************************************************/

title1 "Adjusted Logistic Regression";

proc logistic data=final.bc_data descending;
...
run;


/*************************************************************************/
/* PART 3: EHR DATA VALIDITY                                         */
/*************************************************************************/

ods text = "
^{style [fontweight=bold fontsize=14pt] EHR Data Validity Assessment}

Data quality is important because the accuracy and completeness of EHR data can affect how reliably the dataset reflects the quality of care patients receive. When reviewing this dataset, some variables are likely to be captured accurately, while certain information may be incomplete or missing altogether.  Variables like patient ID, age, insurance, pcp, and clinic are likely to be captured more consistently because they are commonly collected as part of the registration process.  However, breast cancer screening information may be captured less consistently. Follow-up care and missed screening opportunities can also be inaccurate when patients are seen outside of the organization. These gaps can create measurement bias by underestimating screening rates or making disparities appear more significant than they really are.  The dataset reflects documented care more accurately than the full story of patient’s care. 
One of the biggest concerns is imaging performed outside of the organization. A patient who receives a mammogram outside of the organization may appear overdue if that screening is not documented in the EHR.  Missing prior mammograms could make screening rates appear lower than they actually are. This makes it difficult to measure screening rates accurately. Missing prior images can also limit comparison with previous mammograms and may contribute to additional imaging, repeat testing, delayed follow-up, increased costs, and patient safety concerns. Having complete and accessible imaging records can help reduce duplicate testing, improve efficiency, and prevent unnecessary costs.

Important breast cancer screening-related information is also missing from the dataset, including mammogram results and how those results are communicated to patients. The dataset is also missing patient’s family history, risk status, symptoms, and reasons for declining screening.  Without this context, it can be difficult to determine whether a screening gap represents patient preference, clinical decision-making, outside care, incomplete documentation, or a true missed opportunity. The Harvard case study demonstrates why incomplete or inaccurate EHR data matters.  The case describes a patient who received a delay in diagnosis and care due to abnormal mammogram remaining in a draft report.  The automated EHR process communicated to the patient and provider that the mammogram was normal.  This example shows that although EHR data may appear complete, it can still be missing important clinical information. As a result, data quality affects organizational quality reports as well as patient safety. Overall, the findings provide useful insight into potential disparities in documented breast cancer screenings but the EHR may not capture the full picture of up-to-date breast cancer screening rates within the healthcare system.

";

/*************************************************************************/
/* PART 4: EXECUTIVE RECOMMENDATION                                  */
/*************************************************************************/

ods text = "
^{style [fontweight=bold fontsize=14pt] Executive Recommendation}

Include:

* Summary of findings
* Recommended interventions
* Data infrastructure recommendations
* Metrics to monitor
* Final recommendation
";

/*************************************************************************/
/* PART 5: AI EVALUATION			                                     */
/*************************************************************************/

ods text = "
^{style [fontweight=bold fontsize=14pt] Executive Recommendation}

Discuss the following 1-2 paragraphs:
•	Why that AI platform was selected instead of the others
•	What the AI did well
•	What information was missing
•	What information required verification
•	Any potential inaccuracies
•	Whether the output was appropriate for the audience

";
/*************************************************************************/
/* CLOSE ODS                                                            */
/*************************************************************************/

ods html close;

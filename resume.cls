\NeedsTeXFormat{LaTeX2e}[2025/11/01]
\ProvidesExplClass{resume}{2026/10/14}{1.0.0}{Aragorn's Resume Class}

% arguments
\RequirePackage{l3keys2e}
\tl_new:N \l_resume_margin_tl
\tl_new:N \l_resume_section_separator_tl
\tl_new:N \l_resume_item_separator_tl
\tl_new:N \l_resume_point_separator_tl
\keys_define:nn{resume}{
    margin            .tl_set:N  = \l_resume_margin_tl,
    margin            .initial:n = 0.5in,
    section_separator .tl_set:N  = \l_resume_section_separator_tl,
    section_separator .initial:n = 1.2em,
    item_separator    .tl_set:N  = \l_resume_item_separator_tl,
    item_separator    .initial:n = 0.4em,
    point_separator   .tl_set:N  = \l_resume_point_separator_tl,
    point_separator   .initial:n = 0.1em,
    unknown           .code:n    = \PassOptionsToClass{\CurrentOption}{article}
}
\ProcessKeysOptions{resume}

% class
\PassOptionsToClass{letterpaper}{article}
\LoadClass{article}

% margin
\RequirePackage[margin=\l_resume_margin_tl]{geometry}

% remove page number
\pagestyle{empty}

% font
\RequirePackage[sfdefault]{noto}

% title
\RequirePackage{titlesec}
\RequirePackage[normalem]{ulem}
\cs_new_protected:Nn \__resume_uline_hfill:n {\uline{#1\hfill}}
\titleformat{\section}{\bfseries\large\uppercase}{}{0em}{\__resume_uline_hfill:n}
\titlespacing{\section}{0pt}{\l_resume_section_separator_tl}{*0}

% no hyphenation
\hyphenpenalty=10000
\tolerance=10000
\setlength{\emergencystretch}{3em}

% unordered list
\RequirePackage{enumitem}
\setlist[itemize]{
    topsep=\l_resume_point_separator_tl,
    itemsep=\l_resume_point_separator_tl,
    parsep=0em,
    labelsep=3pt,
    leftmargin=10pt
}

% links
\RequirePackage[hidelinks]{hyperref}
\urlstyle{same}

% paragraph indent
\setlength{\parindent}{0pt}
\setlength{\tabcolsep}{0pt}

% header
\tl_new:N \l_resume_header_separator_tl
\cs_new_protected:Nn \__resume_header_begin:n {
    \tl_clear:N \l_resume_header_separator_tl
    \centering
    {\huge\bfseries #1}\\[\l_resume_point_separator_tl]
    \ignorespaces
}
\cs_new_protected:Nn \__resume_header_end: {
    \\
}
\cs_new_protected:Nn \__resume_header_entry:n {
    \l_resume_header_separator_tl#1
    \tl_set:Nn \l_resume_header_separator_tl {\,\,|\,\,}
    \ignorespaces
}
\cs_new_protected:Nn \__resume_header_link:nn {
    \__resume_header_entry:n{\href{#2}{#1}}
}
\cs_new_protected:Nn \__resume_header_email:n {
    \__resume_header_link:nn{#1}{mailto\c_colon_str#1}
}
\cs_new_protected:Nn \__resume_header_phone:nn {
    \__resume_header_link:nn{#1}{tel\c_colon_str#2}
}
\cs_new_protected:Nn \__resume_header_linkedin:n {
    \__resume_header_link:nn{linkedin.com/in/#1}{https\c_colon_str//linkedin.com/in/#1}
}
\cs_new_protected:Nn \__resume_header_github:n {
    \__resume_header_link:nn{github.com/#1}{https\c_colon_str//github.com/#1}
}
\cs_new_protected:Nn \__resume_header_newline: {
    \tl_set:Nn \l_resume_header_separator_tl {\\}
    \ignorespaces
}
\NewDocumentEnvironment{resumeheader}{m}{
    \NewDocumentCommand{\entry}{m}{\__resume_header_entry:n{##1}}
    \NewDocumentCommand{\link}{m m}{\__resume_header_link:nn{##1}{##2}}
    \NewDocumentCommand{\email}{m}{\__resume_header_email:n{##1}}
    \NewDocumentCommand{\phone}{m m}{\__resume_header_phone:nn{##1}{##2}}
    \NewDocumentCommand{\linkedin}{m}{\__resume_header_linkedin:n{##1}}
    \NewDocumentCommand{\github}{m}{\__resume_header_github:n{##1}}
    \RenewDocumentCommand{\newline}{}{\__resume_header_newline:}
    \__resume_header_begin:n{#1}
}{
    \__resume_header_end:
}

% summary
\cs_new_protected:Nn \__resume_summary_begin: {
    \section{Summary}
}
\cs_new_protected:Nn \__resume_summary_end: {
}
\NewDocumentEnvironment{resumesummary}{}{
    \__resume_summary_begin:
}{
    \__resume_summary_end:
}

% experience
\tl_new:N \l_resume_experience_company_tl
\tl_new:N \l_resume_experience_location_tl
\tl_new:N \l_resume_experience_title_tl
\tl_new:N \l_resume_experience_start_tl
\tl_new:N \l_resume_experience_end_tl
\keys_define:nn{resume/experience}{
    company  .tl_set:N = \l_resume_experience_company_tl,
    location .tl_set:N = \l_resume_experience_location_tl,
    title    .tl_set:N = \l_resume_experience_title_tl,
    start    .tl_set:N = \l_resume_experience_start_tl,
    end      .tl_set:N = \l_resume_experience_end_tl,
}
\cs_new_protected:Nn \__resume_experience:nn {
    \tl_clear:N \l_resume_experience_company_tl
    \tl_clear:N \l_resume_experience_location_tl
    \tl_clear:N \l_resume_experience_title_tl
    \tl_clear:N \l_resume_experience_start_tl
    \tl_clear:N \l_resume_experience_end_tl
    \keys_set:nn{resume/experience}{#1}
    \vspace{\l_resume_item_separator_tl}
    \textbf{\l_resume_experience_company_tl} \hfill
    \l_resume_experience_location_tl \\
    \l_resume_experience_title_tl \hfill
    \l_resume_experience_start_tl--\l_resume_experience_end_tl \par
    \begin{itemize}
        #2
    \end{itemize}
}
\cs_new_protected:Nn \__resume_experience_begin: {
    \section{Experience}
}
\cs_new_protected:Nn \__resume_experience_end: {
}
\NewDocumentEnvironment{resumeexperience}{}{
    \NewDocumentCommand{\experience}{O{} +m}{\__resume_experience:nn{##1}{##2}}
    \__resume_experience_begin:
}{
    \__resume_experience_end:
}

% education
\tl_new:N \g_resume_education_school_tl
\tl_new:N \g_resume_education_location_tl
\tl_new:N \g_resume_education_degree_tl
\tl_new:N \g_resume_education_gpa_tl
\tl_new:N \g_resume_education_gpa_max_tl
\tl_new:N \g_resume_education_start_tl
\tl_new:N \g_resume_education_end_tl
\keys_define:nn{resume/education}{
    school   .tl_gset:N = \g_resume_education_school_tl,
    location .tl_gset:N = \g_resume_education_location_tl,
    degree   .tl_gset:N = \g_resume_education_degree_tl,
    gpa      .tl_gset:N = \g_resume_education_gpa_tl,
    gpa_max  .tl_gset:N = \g_resume_education_gpa_max_tl,
    gpa_max  .initial:n = 4.00,
    start    .tl_gset:N = \g_resume_education_start_tl,
    end      .tl_gset:N = \g_resume_education_end_tl,
}
\cs_new_protected:Nn \__resume_education:nn {
    \tl_gclear:N \g_resume_education_school_tl
    \tl_gclear:N \g_resume_education_location_tl
    \tl_gclear:N \g_resume_education_degree_tl
    \tl_gclear:N \g_resume_education_gpa_tl
    \tl_gset:Nn  \g_resume_education_gpa_max_tl{4.00}
    \tl_gclear:N \g_resume_education_start_tl
    \tl_gclear:N \g_resume_education_end_tl
    \keys_set:nn{resume/education}{#1}
    \vspace{\l_resume_item_separator_tl}
    \textbf{\g_resume_education_school_tl} \hfill
    \g_resume_education_location_tl \\
    \g_resume_education_degree_tl
    \tl_if_empty:NF \g_resume_education_gpa_tl{,~ GPA:~ \g_resume_education_gpa_tl/\g_resume_education_gpa_max_tl} \hfill
    \g_resume_education_start_tl--\g_resume_education_end_tl \par
    \tl_if_blank:nF{#2}{
        \begin{itemize}
            #2
        \end{itemize}
    }
}
\cs_new_protected:Nn \__resume_education_begin: {
    \section{Education}
}
\cs_new_protected:Nn \__resume_education_end: {
}
\NewDocumentEnvironment{resumeeducation}{}{
    \NewDocumentCommand{\education}{O{} +m}{\__resume_education:nn{##1}{##2}}
    \__resume_education_begin:
}{
    \__resume_education_end:
}

% skill
\bool_new:N \l_resume_is_first_skill_bool
\tl_new:N \l_resume_skill_group_tl
\keys_define:nn{resume/skill}{
    group .tl_set:N = \l_resume_skill_group_tl,
}
\cs_new_protected:Nn \__resume_skill:nn {
    \tl_clear:N \l_resume_skill_group_tl
    \keys_set:nn{resume/skill}{#1}
    \bool_if:NTF \l_resume_is_first_skill_bool {
        \bool_gset_false:N \l_resume_is_first_skill_bool
        \vspace{\l_resume_item_separator_tl}
    }{
        \vspace{\l_resume_point_separator_tl}
    }
    \textbf{\l_resume_skill_group_tl}:\,#2 \par
}
\cs_new_protected:Nn \__resume_skill_begin: {
    \bool_gset_true:N \l_resume_is_first_skill_bool
    \section{Technical~ Skills}
}
\cs_new_protected:Nn \__resume_skill_end: {
}
\NewDocumentEnvironment{resumeskill}{}{
    \NewDocumentCommand{\skill}{O{} m}{\__resume_skill:nn{##1}{##2}}
    \__resume_skill_begin:
}{
    \__resume_skill_end:
}

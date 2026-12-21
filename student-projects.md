---
title: Student Projects
layout: default
permalink: /student-projects/
lang: en
translation_key: student-projects
summary: Bachelor's and Master's research project opportunities in computational phage biodiscovery, artificial intelligence and genomics at the Globe Institute, University of Copenhagen.
---
*Explore the hidden world of bacteriophages through computational biology, artificial intelligence and genomics.*

The Computational Phage Biodiscovery Group at the Globe Institute, University of Copenhagen, offers research projects for Bachelor’s and Master’s students interested in computational biology, bioinformatics, microbiology, artificial intelligence and evolutionary biology.

Our research explores the diversity, evolution and biology of bacteriophages, with applications ranging from fundamental biological discovery to phage therapy, microbiome engineering and biotechnology.

Student projects are embedded in ongoing research activities and provide opportunities to work with large genomic datasets, protein structures, machine learning models, biological networks and novel computational approaches.

The projects listed below represent potential research directions rather than fixed project descriptions. Individual projects can be adapted to the student’s background, interests, experience and available time. Students are also encouraged to propose their own research ideas within our areas of interest.

<div class="student-info-grid">
  <section class="student-info-panel">
    <h2>Who should apply?</h2>
    <p>We welcome students from backgrounds including:</p>
    <ul>
      <li>Bioinformatics and computational biology</li>
      <li>Biology, microbiology and biotechnology</li>
      <li>Computer science and data science</li>
      <li>Artificial intelligence and machine learning</li>
      <li>Biochemistry and molecular biology</li>
      <li>Mathematics and statistics</li>
    </ul>
    <p>Previous experience with bacteriophages is not required. Programming experience is beneficial for many projects, although the specific requirements depend on the research topic.</p>
  </section>

  <section class="student-info-panel">
    <h2>Interested in a project?</h2>
    <p>Contact Professor Thomas Sicheritz-Pontén with a brief description of your academic background, research interests, relevant experience and preferred project period.</p>
    <p><a class="button" href="{{ '/contact/' | relative_url }}">Contact the group →</a></p>
    <p class="meta">You can also view staff details on the <a href="https://globe.ku.dk/research/hologenomics/sicheritz-group/">official KU group page</a>.</p>
  </section>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<p class="student-scope-note">Specific research questions, computational methods and project scope are defined jointly with each student according to their background, interests and degree level (Bachelor’s or Master’s).</p>

{% for group in site.data.student_projects %}
<section class="project-section">
  <h2 class="project-section-title">{{ group.category }}</h2>
  <div class="student-topic-grid{% if group.projects.size == 4 %} student-topic-grid-four{% endif %}">
    {% for topic in group.projects %}
      <article class="card student-card">
        <h3>{{ topic.title }}</h3>
        <p>{{ topic.description }}</p>
      </article>
    {% endfor %}
  </div>
</section>
{% endfor %}

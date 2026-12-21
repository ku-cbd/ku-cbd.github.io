---
title: Projekter og finansiering
layout: default
lang: da
translation_key: projects
permalink: /da/projects/
---
Vores forskning omfatter grundlæggende fagbiologi, bioinformatik og translationel forskning.

{% assign projects = site.projects | where: 'lang', 'da' | sort: 'start_date' | reverse %}
<section class="project-section">
  <ul class="project-list">
    {% for p in projects %}
      <li class="project-item">
        <div class="project-main">
          <h2><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h2>
          <p class="project-subtitle">{{ p.subtitle }}</p>
        </div>
        <div class="project-meta">
          <span class="project-period">{{ p.period }}</span>
          <span class="project-funder">{{ p.funder }}</span>
        </div>
      </li>
    {% endfor %}
  </ul>
</section>

<p><a href="{{ '/projects/' | relative_url }}">Alle projekter (engelsk) →</a></p>

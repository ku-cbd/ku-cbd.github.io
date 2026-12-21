---
title: Projects and funding
layout: default
permalink: /projects/
lang: en
translation_key: projects
---
Our research spans fundamental phage biology, computational discovery and translational research. Externally funded grants and their formal acknowledgements are listed separately from ongoing group research activities.

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign funded_projects = site.projects | where: "lang", "en" | where_exp: "p", "p.kind != 'research'" | sort: "start_date" | reverse %}
{% assign labels = "Current,Upcoming,Completed" | split: "," %}
{% for label in labels %}
{% capture category_items %}{% for p in funded_projects %}{% assign status = "Current" %}{% if p.start_date > today %}{% assign status = "Upcoming" %}{% elsif p.end_date < today %}{% assign status = "Completed" %}{% endif %}{% if status == label %}<li class="project-item"><div class="project-main"><h3><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h3><p class="project-subtitle">{{ p.subtitle }}</p></div><div class="project-meta"><span class="project-period">{{ p.period }}</span><span class="project-funder">{{ p.funder }}</span></div></li>{% endif %}{% endfor %}{% endcapture %}
{% assign trimmed = category_items | strip %}
{% if trimmed != "" %}
<section class="project-section">
  <h2 class="project-section-title">{{ label }} funded projects</h2>
  <ul class="project-list">{{ trimmed }}</ul>
</section>
{% endif %}
{% endfor %}

{% assign research_projects = site.projects | where: "lang", "en" | where: "kind", "research" | sort: "order" %}
{% if research_projects.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">Ongoing research projects</h2>
  <p class="project-section-intro">Core computational, molecular and applied research activities across the group. Projects may span more than one theme.</p>

  {% assign portfolio_categories = "Computational biodiscovery,Molecular phage biology,Applied phage research" | split: "," %}
  {% for cat in portfolio_categories %}
    {% assign cat_projects = research_projects | where_exp: "p", "p.research_categories contains cat" %}
    {% if cat_projects.size > 0 %}
      <h3 class="project-category-title">{{ cat }}</h3>
      <ul class="project-list">
        {% for p in cat_projects %}
          <li class="project-item project-item-research">
            <div class="project-main">
              <h4><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h4>
              <p class="project-subtitle">{{ p.subtitle }}</p>
            </div>
            <div class="project-meta">
              <a class="project-arrow" href="{{ p.url | relative_url }}" aria-label="Read about {{ p.title | escape }}">Overview →</a>
            </div>
          </li>
        {% endfor %}
      </ul>
    {% endif %}
  {% endfor %}
</section>
{% endif %}

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>Student projects</h2>
  <p>We offer Bachelor’s and Master’s projects embedded in our ongoing research across computational phage discovery, phage–host interactions, engineering, ecology and AI.</p>
  <p><a href="{{ '/student-projects/' | relative_url }}">Browse BSc and MSc student project topics →</a></p>
</section>

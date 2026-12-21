---
title: Projekter og finansiering
layout: default
lang: da
translation_key: projects
permalink: /da/projects/
---
Vores forskning omfatter grundlæggende fagbiologi, beregningsbaseret opdagelse og translationel forskning. Eksternt finansierede bevillinger vises adskilt fra gruppens løbende forskningsprojekter. Hvor en projektside endnu kun findes på engelsk, linker titlen til den engelske projektside.

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign en_funded = site.projects | where: "lang", "en" | where_exp: "p", "p.kind != 'research'" | sort: "start_date" | reverse %}
{% assign da_funded = site.projects | where: "lang", "da" %}
{% assign labels = "Current,Upcoming,Completed" | split: "," %}
{% for label in labels %}
{% capture category_items %}{% for p in en_funded %}{% assign status = "Current" %}{% if p.start_date > today %}{% assign status = "Upcoming" %}{% elsif p.end_date < today %}{% assign status = "Completed" %}{% endif %}{% if status == label %}{% assign localized = da_funded | where: "translation_key", p.translation_key | first %}{% assign item = localized | default: p %}<li class="project-item"><div class="project-main"><h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3><p class="project-subtitle">{{ item.subtitle }}</p></div><div class="project-meta"><span class="project-period">{{ item.period }}</span><span class="project-funder">{{ item.funder }}</span></div></li>{% endif %}{% endfor %}{% endcapture %}
{% assign trimmed = category_items | strip %}
{% if trimmed != "" %}
<section class="project-section">
  <h2 class="project-section-title">{% if label == "Current" %}Igangværende finansierede projekter{% elsif label == "Upcoming" %}Kommende finansierede projekter{% else %}Afsluttede finansierede projekter{% endif %}</h2>
  <ul class="project-list">{{ trimmed }}</ul>
</section>
{% endif %}
{% endfor %}

{% assign research_projects = site.projects | where: "lang", "en" | where: "kind", "research" | sort: "order" %}
{% if research_projects.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">Løbende forskningsprojekter</h2>
  <p class="project-section-intro">Centrale beregningsbaserede, molekylære og anvendte forskningsaktiviteter i gruppen (projektbeskrivelser på engelsk).</p>

  {% assign portfolio_categories = "Computational biodiscovery,Molecular phage biology,Applied phage research" | split: "," %}
  {% for cat in portfolio_categories %}
    {% assign cat_projects = research_projects | where_exp: "p", "p.research_categories contains cat" %}
    {% if cat_projects.size > 0 %}
      <h3 class="project-category-title">{% if cat == "Computational biodiscovery" %}Beregningsbaseret biodiscovery{% elsif cat == "Molecular phage biology" %}Molekylær fagbiologi{% else %}Anvendt fagforskning{% endif %}</h3>
      <ul class="project-list">
        {% for p in cat_projects %}
          <li class="project-item project-item-research">
            <div class="project-main">
              <h4><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h4>
              <p class="project-subtitle">{{ p.subtitle }}</p>
            </div>
            <div class="project-meta">
              <a class="project-arrow" href="{{ p.url | relative_url }}" aria-label="Læs om {{ p.title | escape }}">Oversigt →</a>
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
  <h2>Studenterprojekter</h2>
  <p>Vi udbyder bachelor- og specialeprojekter integreret i vores løbende forskning inden for beregningsbaseret fagopdagelse, fag–vært-interaktioner, fag-engineering, økologi og kunstig intelligens.</p>
  <p><a href="{{ '/da/student-projects/' | relative_url }}">Se emner til bachelor- og specialeprojekter →</a></p>
</section>

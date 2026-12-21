---
title: Projekte und Förderung
layout: default
permalink: /de/projects/
lang: de
translation_key: projects
---
Unsere Arbeit reicht von grundlegender Phagenbiologie über computergestützte Entdeckung bis zur translationalen Forschung. Drittmittelgeförderte Projekte werden getrennt von den laufenden Forschungsprojekten der Gruppe aufgeführt.

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign en_funded = site.projects | where: "lang", "en" | where_exp: "p", "p.kind != 'research'" | sort: "start_date" | reverse %}
{% assign de_funded = site.projects | where: "lang", "de" %}
{% assign labels = "Current,Upcoming,Completed" | split: "," %}
{% for label in labels %}
{% capture category_items %}{% for p in en_funded %}{% assign status = "Current" %}{% if p.start_date > today %}{% assign status = "Upcoming" %}{% elsif p.end_date < today %}{% assign status = "Completed" %}{% endif %}{% if status == label %}{% assign localized = de_funded | where: "translation_key", p.translation_key | first %}{% assign item = localized | default: p %}<li class="project-item"><div class="project-main"><h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3><p class="project-subtitle">{{ item.subtitle }}</p></div><div class="project-meta"><span class="project-period">{{ item.period }}</span><span class="project-funder">{{ item.funder }}</span></div></li>{% endif %}{% endfor %}{% endcapture %}
{% assign trimmed = category_items | strip %}
{% if trimmed != "" %}
<section class="project-section">
  <h2 class="project-section-title">{% if label == "Current" %}Laufende geförderte Projekte{% elsif label == "Upcoming" %}Bevorstehende geförderte Projekte{% else %}Abgeschlossene geförderte Projekte{% endif %}</h2>
  <ul class="project-list">{{ trimmed }}</ul>
</section>
{% endif %}
{% endfor %}

{% assign research_projects = site.projects | where: "lang", "de" | where: "kind", "research" | sort: "order" %}
{% if research_projects.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">Laufende Forschungsprojekte</h2>
  <p class="project-section-intro">Zentrale computergestützte, molekulare und angewandte Forschungsaktivitäten der Arbeitsgruppe.</p>

  {% assign portfolio_categories = "Computational biodiscovery,Molecular phage biology,Applied phage research" | split: "," %}
  {% for cat in portfolio_categories %}
    {% assign cat_projects = research_projects | where_exp: "p", "p.research_categories contains cat" %}
    {% if cat_projects.size > 0 %}
      <h3 class="project-category-title">{% if cat == "Computational biodiscovery" %}Computergestützte Biodiscovery{% elsif cat == "Molecular phage biology" %}Molekulare Phagenbiologie{% else %}Angewandte Phagenforschung{% endif %}</h3>
      <ul class="project-list">
        {% for p in cat_projects %}
          <li class="project-item project-item-research">
            <div class="project-main">
              <h4><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h4>
              <p class="project-subtitle">{{ p.subtitle }}</p>
            </div>
            <div class="project-meta">
              <a class="project-arrow" href="{{ p.url | relative_url }}" aria-label="Überblick zu {{ p.title | escape }}">Überblick →</a>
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
  <h2>Projekte für Studierende</h2>
  <p>Wir bieten Bachelor- und Masterarbeiten an, die direkt in unsere Forschung zu computergestützter Phagenentdeckung, Phagen-Wirt-Interaktionen, Engineering, Ökologie und KI eingebettet sind.</p>
  <p><a href="{{ '/de/student-projects/' | relative_url }}">Themen für Bachelor- und Masterarbeiten ansehen →</a></p>
</section>

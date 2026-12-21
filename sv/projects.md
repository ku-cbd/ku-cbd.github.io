---
title: Projekt och finansiering
layout: default
permalink: /sv/projects/
lang: sv
translation_key: projects
---
Vår forskning spänner över grundläggande fagbiologi, beräkningsbaserad upptäckt och translationell forskning. Externt finansierade bidrag listas separat från gruppens löpande forskningsprojekt.

{% assign today = site.time | date: "%Y-%m-%d" %}
{% assign en_funded = site.projects | where: "lang", "en" | where_exp: "p", "p.kind != 'research'" | sort: "start_date" | reverse %}
{% assign sv_funded = site.projects | where: "lang", "sv" %}
{% assign labels = "Current,Upcoming,Completed" | split: "," %}
{% for label in labels %}
{% capture category_items %}{% for p in en_funded %}{% assign status = "Current" %}{% if p.start_date > today %}{% assign status = "Upcoming" %}{% elsif p.end_date < today %}{% assign status = "Completed" %}{% endif %}{% if status == label %}{% assign localized = sv_funded | where: "translation_key", p.translation_key | first %}{% assign item = localized | default: p %}<li class="project-item"><div class="project-main"><h3><a href="{{ item.url | relative_url }}">{{ item.title }}</a></h3><p class="project-subtitle">{{ item.subtitle }}</p></div><div class="project-meta"><span class="project-period">{{ item.period }}</span><span class="project-funder">{{ item.funder }}</span></div></li>{% endif %}{% endfor %}{% endcapture %}
{% assign trimmed = category_items | strip %}
{% if trimmed != "" %}
<section class="project-section">
  <h2 class="project-section-title">{% if label == "Current" %}Pågående finansierade projekt{% elsif label == "Upcoming" %}Kommande finansierade projekt{% else %}Avslutade finansierade projekt{% endif %}</h2>
  <ul class="project-list">{{ trimmed }}</ul>
</section>
{% endif %}
{% endfor %}

{% assign research_projects = site.projects | where: "lang", "en" | where: "kind", "research" | sort: "order" %}
{% if research_projects.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">Löpande forskningsprojekt</h2>
  <p class="project-section-intro">Centrala beräkningsbaserade, molekylära och tillämpade forskningsaktiviteter i gruppen.</p>

  {% assign portfolio_categories = "Computational biodiscovery,Molecular phage biology,Applied phage research" | split: "," %}
  {% for cat in portfolio_categories %}
    {% assign cat_projects = research_projects | where_exp: "p", "p.research_categories contains cat" %}
    {% if cat_projects.size > 0 %}
      <h3 class="project-category-title">{% if cat == "Computational biodiscovery" %}Beräkningsbaserad biodiscovery{% elsif cat == "Molecular phage biology" %}Molekylär fagbiologi{% else %}Tillämpad fagforskning{% endif %}</h3>
      <ul class="project-list">
        {% for p in cat_projects %}
          <li class="project-item project-item-research">
            <div class="project-main">
              <h4><a href="{{ p.url | relative_url }}">{{ p.title }}</a></h4>
              <p class="project-subtitle">{{ p.subtitle }}</p>
            </div>
            <div class="project-meta">
              <a class="project-arrow" href="{{ p.url | relative_url }}" aria-label="Läs om {{ p.title | escape }}">Översikt →</a>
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
  <h2>Studentprojekt</h2>
  <p>Vi erbjuder kandidat- och masterprojekt integrerade i vår pågående forskning inom beräkningsbaserad fagupptäckt, fag–värd-interaktioner, fagengineering, ekologi och AI.</p>
  <p><a href="{{ '/sv/student-projects/' | relative_url }}">Se ämnen för kandidat- och masterprojekt →</a></p>
</section>

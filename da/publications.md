---
title: Publikationer
layout: default
permalink: /da/publications/
lang: da
translation_key: publications
summary: Udvalgte videnskabelige artikler, oversigtsartikler, preprints og perspektiver om bakteriofager fra Computational Phage Biodiscovery Group.
---
Udvalgte videnskabelige artikler, oversigtsartikler og preprints om bakteriofager fra Computational Phage Biodiscovery Group og samarbejdspartnere. Den fuldstændige publikationsliste findes i [Københavns Universitets forskningsportal](https://researchprofiles.ku.dk/).

{% assign articles = site.data.publications | where: "type", "article" %}
{% assign years = articles | map: "year" | uniq | sort | reverse %}
<section class="project-section">
  <h2 class="project-section-title">Fagfællebedømte artikler og oversigtsartikler</h2>
  {% for yr in years %}
    {% assign yr_pubs = articles | where: "year", yr %}
    <h3 class="project-category-title">{{ yr }}</h3>
    <ul class="project-list pub-list">
      {% for p in yr_pubs %}
        <li class="project-item pub-item">
          <div class="project-main">
            <h4>{{ p.title }}</h4>
            <p class="pub-authors">{{ p.authors }}</p>
            <p class="pub-venue"><em>{{ p.journal }}</em> · {{ p.year }}</p>
          </div>
          <div class="project-meta pub-links">
            {% if p.doi %}<a class="pub-link" href="https://doi.org/{{ p.doi }}">DOI</a>{% endif %}
            {% if p.pmid %}<a class="pub-link" href="https://pubmed.ncbi.nlm.nih.gov/{{ p.pmid }}/">PubMed</a>{% endif %}
          </div>
        </li>
      {% endfor %}
    </ul>
  {% endfor %}
</section>

{% assign preprints = site.data.publications | where: "type", "preprint" %}
{% if preprints.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <h2 class="project-section-title">Preprints</h2>
  <ul class="project-list pub-list">
    {% for p in preprints %}
      <li class="project-item pub-item">
        <div class="project-main">
          <h4>{{ p.title }}</h4>
          <p class="pub-authors">{{ p.authors }}</p>
          <p class="pub-venue"><em>{{ p.journal }}</em> · {{ p.year }}</p>
        </div>
        <div class="project-meta pub-links">
          {% if p.doi %}<a class="pub-link" href="https://doi.org/{{ p.doi }}">bioRxiv DOI</a>{% endif %}
        </div>
      </li>
    {% endfor %}
  </ul>
</section>
{% endif %}

{% assign perspectives = site.data.publications | where: "type", "perspective" %}
{% if perspectives.size > 0 %}
<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="project-section">
  <details class="collab-country pub-perspectives">
    <summary class="collab-summary">
      <span class="collab-country-name">Internationale fagperspektiver (inPhocus)</span>
      <span class="collab-count">{{ perspectives.size }} artikler</span>
    </summary>
    <ul class="project-list collab-list pub-list">
      {% for p in perspectives %}
        <li class="project-item pub-item">
          <div class="project-main">
            <h4>{{ p.title }}</h4>
            <p class="pub-authors">{{ p.authors }}</p>
            <p class="pub-venue"><em>{{ p.journal }}</em> · {{ p.year }}</p>
          </div>
          <div class="project-meta pub-links">
            {% if p.pmid %}<a class="pub-link" href="https://pubmed.ncbi.nlm.nih.gov/{{ p.pmid }}/">PubMed</a>{% endif %}
          </div>
        </li>
      {% endfor %}
    </ul>
  </details>
</section>
{% endif %}

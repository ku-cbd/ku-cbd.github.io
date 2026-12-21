---
home: true
lang: de
layout: default
permalink: /de/
title: Forschung an Bakteriophagen
translation_key: home
---
<section class="home-hero">
  {% include banner.html %}
  <div class="home-intro">
    <div class="eyebrow">Forschungsgruppe · Kopenhagen</div>
    <h1>Bakteriophagen verstehen, entdecken und nutzen</h1>
    <div class="home-intro-row">
      <p>Wir verbinden künstliche Intelligenz, Genomik, strukturelle Bioinformatik und Mikrobiologie, um Bakteriophagen zu entdecken, ihre Biologie zu verstehen und ihre Anwendungen im Rahmen von One Health zu erforschen.</p>
      <a class="button" href="{{ '/de/research/' | relative_url }}">Unsere Forschung →</a>
    </div>
  </div>
</section>

{% assign default_style = site.illustration_style | default: 'victorian' %}
<div class="grid">
  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/de/projects/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img
        src="{% if default_style == 'pencil' %}{{ '/assets/images/cards_pencil/projects.jpg' | relative_url }}{% else %}{{ '/assets/images/cards/projects.jpg' | relative_url }}{% endif %}"
        data-style-img="true"
        data-victorian-src="{{ '/assets/images/cards/projects.jpg' | relative_url }}"
        data-victorian-w="800"
        data-victorian-h="400"
        data-pencil-src="{{ '/assets/images/cards_pencil/projects.jpg' | relative_url }}"
        data-pencil-w="800"
        data-pencil-h="400"
        alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/de/projects/' | relative_url }}">Projekte</a></h2>
      <p>Geförderte Forschungsprojekte und Ergebnisse.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/de/resources/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img
        src="{% if default_style == 'pencil' %}{{ '/assets/images/cards_pencil/resources.jpg' | relative_url }}{% else %}{{ '/assets/images/cards/resources.jpg' | relative_url }}{% endif %}"
        data-style-img="true"
        data-victorian-src="{{ '/assets/images/cards/resources.jpg' | relative_url }}"
        data-victorian-w="800"
        data-victorian-h="400"
        data-pencil-src="{{ '/assets/images/cards_pencil/resources.jpg' | relative_url }}"
        data-pencil-w="800"
        data-pencil-h="400"
        alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/de/resources/' | relative_url }}">Ressourcen</a></h2>
      <p>Software, Datenbanken und wissenschaftliche Plattformen.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/de/people/' | relative_url }}" tabindex="-1" aria-hidden="true">
      <img
        src="{% if default_style == 'pencil' %}{{ '/assets/images/cards_pencil/people.jpg' | relative_url }}{% else %}{{ '/assets/images/cards/people.jpg' | relative_url }}{% endif %}"
        data-style-img="true"
        data-victorian-src="{{ '/assets/images/cards/people.jpg' | relative_url }}"
        data-victorian-w="800"
        data-victorian-h="400"
        data-pencil-src="{{ '/assets/images/cards_pencil/people.jpg' | relative_url }}"
        data-pencil-w="800"
        data-pencil-h="400"
        alt="" width="800" height="400" decoding="async">
    </a>
    <div class="card-illustrated-body">
      <h2><a href="{{ '/de/people/' | relative_url }}">Personen</a></h2>
      <p>Unsere Arbeitsgruppe und Kooperationen.</p>
    </div>
  </article>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>Unser wissenschaftlicher Schwerpunkt</h2>
  <p class="focus-lead">Phagenbiologie und Evolution, computergestützte Biodiscovery, Phagen-Wirt-Interaktionen, computergestütztes Phagen-Engineering und translationale Forschung.</p>
  <ul class="theme-list">
    {% assign research_items = site.research | where: "lang", "de" %}
    {% for item in research_items %}
      <li><a href="{{ item.url | relative_url }}">{{ item.title }}</a></li>
    {% endfor %}
  </ul>
</section>

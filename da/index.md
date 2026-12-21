---
home: true
lang: da
layout: default
permalink: /da/
title: Forskning i bakteriofager
translation_key: home
---
<section class="home-hero">
  {% include banner.html %}
  <div class="home-intro">
    <div class="eyebrow">Forskningsgruppe · København</div>
    <h1>At forstå, opdage og anvende bakteriofager</h1>
    <div class="home-intro-row">
      <p>Vi kombinerer kunstig intelligens, genomik, strukturel bioinformatik og mikrobiologi for at opdage bakteriofager, forstå deres biologi og undersøge deres anvendelser inden for One Health.</p>
      <a class="button" href="{{ '/da/research/' | relative_url }}">Udforsk vores forskning →</a>
    </div>
  </div>
</section>

{% assign default_style = site.illustration_style | default: 'victorian' %}
<div class="grid">
  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/da/projects/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/da/projects/' | relative_url }}">Projekter</a></h2>
      <p>Finansieret forskning og forskningsprojekter.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/da/resources/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/da/resources/' | relative_url }}">Ressourcer</a></h2>
      <p>Software, databaser og videnskabelige platforme.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/da/people/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/da/people/' | relative_url }}">Personer</a></h2>
      <p>Vores forskningsgruppe og samarbejder.</p>
    </div>
  </article>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>Vores videnskabelige fokus</h2>
  <p class="focus-lead">Fagbiologi og evolution, beregningsbaseret biodiscovery, fag–vært-interaktioner, beregningsbaseret fag-engineering og translationel forskning.</p>
  <ul class="theme-list">
    {% assign research_items = site.research | where: "lang", "da" %}
    {% for item in research_items %}
      <li><a href="{{ item.url | relative_url }}">{{ item.title }}</a></li>
    {% endfor %}
  </ul>
</section>

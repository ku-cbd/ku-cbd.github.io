---
home: true
lang: sv
layout: default
permalink: /sv/
title: Forskning om bakteriofager
translation_key: home
---
<section class="home-hero">
  {% include banner.html %}
  <div class="home-intro">
    <div class="eyebrow">Forskargrupp · Köpenhamn</div>
    <h1>Att förstå, upptäcka och använda bakteriofager</h1>
    <div class="home-intro-row">
      <p>Vi kombinerar artificiell intelligens, genomik, strukturell bioinformatik och mikrobiologi för att upptäcka bakteriofager, förstå deras biologi och utforska deras användning inom One Health.</p>
      <a class="button" href="{{ '/sv/research/' | relative_url }}">Utforska vår forskning →</a>
    </div>
  </div>
</section>

{% assign default_style = site.illustration_style | default: 'victorian' %}
<div class="grid">
  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/sv/projects/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/sv/projects/' | relative_url }}">Projekt</a></h2>
      <p>Finansierad forskning och pågående projekt.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/sv/resources/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/sv/resources/' | relative_url }}">Resurser</a></h2>
      <p>Programvara, databaser och vetenskapliga plattformar.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/sv/people/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/sv/people/' | relative_url }}">Personer</a></h2>
      <p>Vår forskargrupp och våra samarbeten.</p>
    </div>
  </article>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>Vårt vetenskapliga fokus</h2>
  <p class="focus-lead">Fagbiologi och evolution, beräkningsbaserad biodiscovery, fag–värd-interaktioner, beräkningsbaserad fagengineering och translationell forskning.</p>
  <ul class="theme-list">
    {% assign research_items = site.research | where: "lang", "sv" %}
    {% for item in research_items %}
      <li><a href="{{ item.url | relative_url }}">{{ item.title }}</a></li>
    {% endfor %}
  </ul>
</section>

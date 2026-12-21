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
    <div class="eyebrow">Globe Institute · University of Copenhagen</div>
    <h1>Forskning i bakteriofager</h1>
    <div class="home-intro-row">
      <p>Vi kombinerer kunstig intelligens, genomik, strukturbiologi og mikrobiologi for at opdage bakteriofager, forstå deres biologi og undersøge deres anvendelser inden for One Health.</p>
      <a class="button" href="{{ '/research/' | relative_url }}">Udforsk vores forskning →</a>
    </div>
  </div>
</section>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2 class="spotlight-heading">Udvalgt projekt</h2>
  {% assign da_projects = site.projects | where: "lang", "da" %}
  {% for project in da_projects %}
    <article class="spotlight">
      <a class="spotlight-media" href="{{ project.url | relative_url }}" tabindex="-1" aria-hidden="true">
        <img src="{{ '/assets/images/cards/muk.jpg' | relative_url }}" alt="" width="720" height="480" decoding="async">
      </a>
      <div class="spotlight-body">
        <div class="eyebrow">Nationalt baseline-studie</div>
        <h3><a href="{{ project.url | relative_url }}">{{ project.title }}</a></h3>
        <p>{{ project.subtitle }}</p>
        <div class="spotlight-footer">
          <span class="meta">{{ project.funder }} · {{ project.period }}</span>
          <a class="spotlight-link" href="{{ project.url | relative_url }}">Læs om projektet →</a>
        </div>
      </div>
    </article>
  {% endfor %}
</section>

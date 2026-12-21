---
home: true
lang: el
layout: default
permalink: /el/
title: Έρευνα στους βακτηριοφάγους
translation_key: home
---
<section class="home-hero">
  {% include banner.html %}
  <div class="home-intro">
    <div class="eyebrow">Ερευνητική ομάδα · Κοπεγχάγη</div>
    <h1>Κατανόηση, ανακάλυψη και αξιοποίηση βακτηριοφάγων</h1>
    <div class="home-intro-row">
      <p>Συνδυάζουμε την τεχνητή νοημοσύνη, τη γονιδιωματική, τη δομική βιοπληροφορική και τη μικροβιολογία για να ανακαλύπτουμε βακτηριοφάγους, να κατανοούμε τη βιολογία τους και να διερευνούμε τις εφαρμογές τους στο πλαίσιο της Ενιαίας Υγείας (One Health).</p>
      <a class="button" href="{{ '/el/research/' | relative_url }}">Εξερευνήστε την έρευνά μας →</a>
    </div>
  </div>
</section>

{% assign default_style = site.illustration_style | default: 'victorian' %}
<div class="grid">
  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/el/projects/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/el/projects/' | relative_url }}">Έργα</a></h2>
      <p>Χρηματοδοτούμενα έργα και ερευνητικά αποτελέσματα.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/el/resources/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/el/resources/' | relative_url }}">Εργαλεία</a></h2>
      <p>Λογισμικό, βάσεις δεδομένων και επιστημονικές πλατφόρμες.</p>
    </div>
  </article>

  <article class="card card-illustrated">
    <a class="card-illustrated-media" href="{{ '/el/people/' | relative_url }}" tabindex="-1" aria-hidden="true">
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
      <h2><a href="{{ '/el/people/' | relative_url }}">Ομάδα</a></h2>
      <p>Η ερευνητική μας ομάδα και οι συνεργασίες μας.</p>
    </div>
  </article>
</div>

<div class="atlas-rule" aria-hidden="true"><span>◆</span></div>

<section class="editorial-band">
  <h2>Ο επιστημονικός μας προσανατολισμός</h2>
  <p class="focus-lead">Βιολογία και εξέλιξη φάγων, υπολογιστική βιοανακάλυψη, αλληλεπιδράσεις φάγων και ξενιστών, υπολογιστική μηχανική φάγων και μεταφραστική έρευνα.</p>
  <ul class="theme-list">
    {% assign research_items = site.research | where: "lang", "el" %}
    {% for item in research_items %}
      <li><a href="{{ item.url | relative_url }}">{{ item.title }}</a></li>
    {% endfor %}
  </ul>
</section>
